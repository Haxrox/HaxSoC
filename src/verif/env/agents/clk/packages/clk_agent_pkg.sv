package clk_agent_pkg;
  /* UVM */
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  import clk_share_pkg::*;
  import hax_log_pkg::*;

  `include "clk_agent_cfg.sv"
  `include "clk_sequencer.sv"
  `include "clk_monitor.sv"
  `include "clk_driver.sv"
  `include "clk_agent.sv"
endpackage : clk_agent_pkg
