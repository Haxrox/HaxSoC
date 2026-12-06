class clk_gate_seq extends hax_cmd_seq_base #(clk_seq_item, clk_cmd_e);
  `uvm_object_utils(clk_gate_seq)

  constraint cmd_c {
    cmd == CLK_CMD_GATE;
  }

  extern function new(string name = "clk_gate_seq");
endclass : clk_gate_seq

function clk_gate_seq::new(string name = "clk_gate_seq");
  super.new(name);
  this.cmd = CLK_CMD_GATE;
endfunction : new
