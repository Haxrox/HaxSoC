class clk_ungate_seq extends uvm_sequence #(clk_seq_item);
  `uvm_object_utils(clk_ungate_seq)

  extern function new(string name = "clk_ungate_seq");
  extern virtual task body();
endclass : clk_ungate_seq

function clk_ungate_seq::new(string name = "clk_ungate_seq");
  super.new(name);
endfunction : new

task clk_ungate_seq::body();
  clk_seq_item item;
  item = clk_seq_item::type_id::create("item");

  start_item(item);
  item.cmd = CLK_CMD_UNGATE;
  finish_item(item);
endtask : body
