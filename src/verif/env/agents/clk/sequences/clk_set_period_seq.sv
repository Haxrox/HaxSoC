class clk_set_period_seq extends uvm_sequence #(clk_seq_item);
  `uvm_object_utils(clk_set_period_seq)

  rand int unsigned clk_period_ns;

  extern function new(string name = "clk_set_period_seq");
  extern virtual task body(uvm_phase phase);
endclass : clk_set_period_seq

function clk_set_period_seq::new(string name = "clk_set_period_seq");
  super.new(name);
endfunction : new

task clk_set_period_seq::body(uvm_phase phase);
  clk_seq_item item;

  super.body();
  item = clk_seq_item::type_id::create("item");

  start_item(item);
  item.cmd = CLK_CMD_SET;
  item.period_ns = clk_period_ns;
  finish_item(item);
endtask : body
