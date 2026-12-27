package hax_common_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  typedef enum bit {
    true = 1'b1,
    false = 1'b0
  } bool;

  localparam bool TRUE = true;
  localparam bool FALSE = false;

  `include "hax_cmd_seq_base.sv"
  `include "hax_printer.sv"
endpackage : hax_common_pkg
