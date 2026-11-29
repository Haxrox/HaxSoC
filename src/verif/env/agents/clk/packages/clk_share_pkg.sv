package clk_share_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  typedef enum {
    CLK_CMD_SET,
    CLK_CMD_GATE,
    CLK_CMD_UNGATE,
    CLK_CMD_WAIT
  } clk_cmd_e;

  `include "clk_seq_item.sv"
endpackage : clk_share_pkg
