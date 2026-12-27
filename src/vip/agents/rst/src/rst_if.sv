interface rst_if
  import rst_share_pkg::*;
  import uvm_pkg::*;
# ( )
(
  input logic clk,
  input logic src_rst,
  output logic rst_out
);
  `include "uvm_macros.svh";

  uvm_active_passive_enum is_active = UVM_ACTIVE;
  rst_mode_e rst_mode               = RST_DISCONNECTED;
  logic internal_rst                = !reset();

  assign rst_out = (is_active == UVM_ACTIVE) ? internal_rst : src_rst;

  function automatic logic reset();
    return rst_mode == RST_DISCONNECTED ? 1'bx : (rst_mode == RST_ACTIVE_HIGH);
  endfunction : reset

  task automatic assert_reset(rst_sync_mode_e sync_mode);
    case (sync_mode)
      RST_ASYNC: begin
        internal_rst <= reset();
      end
      RST_SYNC: begin
        @(posedge clk);
        internal_rst <= reset();
      end
      default: begin
        `uvm_fatal("rst_if", $sformatf(hax_log_pkg::MSG_BAD_MODE, $typename(sync_mode), sync_mode.name));
      end
    endcase

    @(posedge clk);
  endtask : assert_reset

  task automatic deassert_reset(rst_sync_mode_e sync_mode);
    case (sync_mode)
      RST_ASYNC: begin
        internal_rst <= ~(reset());
      end
      RST_SYNC: begin
        @(posedge clk);
        internal_rst <= ~(reset());
      end
      default: begin
        `uvm_fatal("rst_if", $sformatf(hax_log_pkg::MSG_BAD_MODE, $typename(sync_mode), sync_mode.name()));
      end
    endcase
    @(posedge clk);
  endtask : deassert_reset
endinterface : rst_if
