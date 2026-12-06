package clk_share_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  import hax_common_pkg::*;

  typedef enum {
    CLK_CMD_SET,
    CLK_CMD_GATE,
    CLK_CMD_UNGATE,
    CLK_CMD_WAIT
  } clk_cmd_e;

  typedef enum {
    CLK_UNIT_PS,
    CLK_UNIT_NS,
    CLK_UNIT_MHZ,
    CLK_UNIT_GHZ
  } clk_units_e;

  typedef struct packed {
    int unsigned magnitude;
    clk_units_e unit;
  } clk_period_t;

  // `include "clk_period_spec.sv"
  `include "clk_seq_item.sv"
endpackage : clk_share_pkg
