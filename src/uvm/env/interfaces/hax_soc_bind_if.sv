module hax_soc_bind_if
  import uvm_pkg::*;
  import hax_soc_env_pkg::*;
#(
  parameter uvm_active_passive_enum clk_active_passive = UVM_ACTIVE,
  parameter uvm_active_passive_enum rst_active_passive = UVM_ACTIVE
) (
  // `include "hax_soc_signals.svh"
  `include "hax_soc_bind_signals.svh"
);
  // `include "uvm_macros.svh"
  /* verilator lint_off PINMISSING */
  clk_if u_clk_if ( );
  // /* verilator lint_on PINMISSING */
  generate
    if (clk_active_passive == UVM_ACTIVE) begin
      assign u_clk_if.src_clk = 1'bz;
      assign clk = u_clk_if.clk_out;
    end else begin
      assign u_clk_if.src_clk = clk;
      assign clk = u_clk_if.clk_out;
    end
  endgenerate

  rst_if u_rst_if (
    .clk(u_clk_if.clk_out)
  );
  generate
    if (rst_active_passive == UVM_ACTIVE) begin
      assign u_rst_if.src_rst = 1'bz;
      assign rst_n = u_rst_if.rst_out;
    end else begin
      assign u_rst_if.src_rst = rst_n;
      assign rst_n = u_rst_if.rst_out;
    end
  endgenerate

  initial begin
    hax_soc_env_pkg::hax_soc_env::configure(
      .env_path("uvm_test_top.hax_soc_env"),
      .clk_vif_active_passive(clk_active_passive),
      .rst_vif_active_passive(rst_active_passive),
      .clk_vif(u_clk_if),
      .rst_vif(u_rst_if)
    );
  end

endmodule : hax_soc_bind_if
