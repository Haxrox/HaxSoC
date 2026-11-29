class clk_gate_seq extends uvm_sequence #(clk_seq_item);
  `uvm_object_utils(clk_gate_seq)

  extern function new(string name = "clk_gate_seq");
  extern virtual task body();
endclass : clk_gate_seq

function clk_gate_seq::new(string name = "clk_gate_seq");
  super.new(name);
endfunction : new

task clk_gate_seq::body();
  clk_seq_item item;
  item = clk_seq_item::type_id::create("item");

  start_item(item);
  item.cmd = CLK_CMD_GATE;
  finish_item(item);
endtask : body
