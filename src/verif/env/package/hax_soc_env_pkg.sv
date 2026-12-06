package hax_soc_env_pkg;
  /* UVM */
  `include "uvm_macros.svh"
  import uvm_pkg::*;

  /* HaxSoC */
  import hax_log_pkg::*;

  import clk_agent_pkg::*;
  import clk_share_pkg::*;

  import rst_agent_pkg::*;
  import rst_share_pkg::*;

  /* HaxSoC */
  `include "hax_soc_env.sv"

endpackage : hax_soc_env_pkg
