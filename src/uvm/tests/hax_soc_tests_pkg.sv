package hax_soc_tests_pkg;
  /* UVM */
  `include "uvm_macros.svh"
  import uvm_pkg::*;

  /* HaxSoC */
  import hax_log_pkg::*;
  import hax_soc_env_pkg::*;
  import hax_soc_sequence_pkg::*;

  /* Clk Sequences */
  import clk_seq_pkg::*;
  import rst_seq_pkg::*;

  /* Base tests */
  `include "base/hax_soc_base_test.sv"

  /* Clk tests */
  `include "clk_agent_test.sv"
  `include "clk_agent_exploration_test.sv"

  /* Rst tests */
  `include "rst_agent_test.sv"

endpackage : hax_soc_tests_pkg
