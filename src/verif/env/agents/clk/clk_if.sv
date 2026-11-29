interface clk_if #( )
(
  input logic src_clk,
  output logic clk_out

);
  realtime clk_half_period = 5ps;
  logic gen_clk = 1'b0;
  logic is_active = 1'b1;
  logic clk_en = 1'b1;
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
      #(clk_half_period);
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

  assign clk_out = ((is_active) ? gen_clk : src_clk) & clk_en_latch;

  function automatic start();
    clk_en = 1'b1;
  endfunction : start

  function automatic stop();
    clk_en = 1'b0;
  endfunction : stop

  function automatic set_clk_period(realtime period);
    clk_half_period = period / 2;
  endfunction : set_clk_period

  task automatic wait_cycles(int num_cycles);
    if (clk_en_latch == 1'b0) begin
      repeat (num_cycles) #(clk_half_period * 2);
    end else begin
      repeat (num_cycles) @(posedge clk_out);
    end
  endtask : wait_cycles
endinterface : clk_if
