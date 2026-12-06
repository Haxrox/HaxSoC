interface clk_if
  import clk_share_pkg::*;
  import uvm_pkg::*;
#( )
(
  input logic src_clk,
  output logic clk_out
);
  `include "uvm_macros.svh";

  uvm_active_passive_enum is_active = UVM_ACTIVE;
  realtime clk_half_period_ps       = 1000ps;
  logic gen_clk                     = 1'b0;
  logic clk_en                      = 1'b1;
  logic clk_en_latch;

`ifndef NO_SVA
  clk_if_sva clk_sva (
    .clk(src_clk),
    .clk_out(clk_out),
    .clk_en(clk_en),
    .is_active(is_active),
    .checks_enable(1'b1)
  );
`endif

  initial begin
    forever begin
      #(clk_half_period_ps);
      gen_clk = ~gen_clk;
    end
  end

  // Latch is_active to avoid glitches on clk_out when is_active changes
  // Essentially a clock gate
  always_latch begin
    if (!gen_clk) begin
      clk_en_latch = clk_en;
    end
  end

  assign clk_out = ((is_active == UVM_ACTIVE) ? gen_clk : src_clk) & clk_en_latch;

  function automatic start();
    clk_en = 1'b1;
  endfunction : start

  function automatic stop();
    clk_en = 1'b0;
  endfunction : stop

  function automatic bit set_clk_period(clk_period_t clk_period);
    case (clk_period.unit)
      CLK_UNIT_PS: clk_half_period_ps = clk_period.magnitude / 2;
      CLK_UNIT_NS: clk_half_period_ps = (clk_period.magnitude * 1000ps) / 2;
      CLK_UNIT_MHZ: clk_half_period_ps = (1_000_000ps / clk_period.magnitude) / 2;
      CLK_UNIT_GHZ: clk_half_period_ps = (1_000ps / clk_period.magnitude) / 2;
      default: begin
        `uvm_error("CLK_IF", $sformatf("Invalid clock unit %s", clk_period.unit.name()))
        clk_half_period_ps = 500ps; // Default to
        return 0;
      end
    endcase

    return 1;
  endfunction : set_clk_period

  task automatic wait_cycles(int num_cycles);
    if (clk_en == 1'b0) begin
      repeat (num_cycles) #(clk_half_period_ps * 2);
    end else begin
      repeat (num_cycles) @(posedge clk_out);
    end
  endtask : wait_cycles
endinterface : clk_if
