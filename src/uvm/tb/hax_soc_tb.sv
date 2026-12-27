module hax_soc_tb;
  /* UVM */
  `include "uvm_macros.svh"
  import uvm_pkg::*;

  /* HaxSoC */
  import hax_soc_tb_pkg::*;

  logic clk;
  // logic clk_en;
  // logic rst_n;

  /* Interface is binded via hax_soc_bind_if */
  /* verilator lint_off PINMISSING */
  hax_soc u_hax_soc (
    // .clk(clk)
  );
  /* verilator lint_on PINMISSING */

  // How to get this into the bind_if?
  // clk_if u_clk_if (
  //   .clk(clk),
  //   .clk_en(clk_en)
  // );

  /* verilator lint_off ASSIGNIN */
  bind hax_soc hax_soc_bind_if #(
    // .clk_active_passive(UVM_ACTIVE)
  ) u_hax_soc_bind_if (
    .*
  );
  /* verilator lint_on ASSIGNIN */

  initial begin
    automatic string dump_file = "";
    if ($value$plusargs("DUMP_FILE=%s", dump_file) || $test$plusargs("DUMP")) begin
      if (dump_file == "") dump_file = "hax_soc_tb.vcd";
      $display("[INFO] Dumping waveform to %s", dump_file);
      $dumpfile(dump_file);
      $dumpvars(0, hax_soc_tb);
    end
  end

  initial begin
    `uvm_info("hax_soc_tb", $sformatf("Starting hax_soc_tb | seed: %0d", $get_initial_random_seed()), UVM_LOW);
    // uvm_config_db#(virtual clk_if)::set(null, "uvm_test_top.hax_soc_env", "clk_vif", u_hax_soc.u_hax_soc_bind_if.u_clk_if);
    `uvm_info("hax_soc_tb", "Starting UVM test", UVM_LOW);
    run_test();
  end
endmodule : hax_soc_tb
