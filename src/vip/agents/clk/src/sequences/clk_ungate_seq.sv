class clk_ungate_seq extends hax_cmd_seq_base #(clk_seq_item, clk_cmd_e);
  `uvm_object_utils(clk_ungate_seq)

  constraint cmd_c {
    cmd == CLK_CMD_UNGATE;
  }

  extern function new(string name = "clk_ungate_seq");
endclass : clk_ungate_seq

function clk_ungate_seq::new(string name = "clk_ungate_seq");
  super.new(name);
  this.cmd = CLK_CMD_UNGATE;
endfunction : new
