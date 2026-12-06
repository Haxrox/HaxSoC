class clk_wait_seq extends uvm_sequence #(clk_seq_item);
  `uvm_object_utils(clk_wait_seq)

  rand int unsigned wait_num_cycles;

  constraint wait_num_cycles_c {
    wait_num_cycles inside {[0:10]};
  }

  extern function new(string name = "clk_wait_seq");
  extern virtual task body();
endclass : clk_wait_seq

function clk_wait_seq::new(string name = "clk_wait_seq");
  super.new(name);
endfunction

task clk_wait_seq::body();
  clk_seq_item item;
  item = clk_seq_item::type_id::create("item");
  start_item(item);
  item.cmd = CLK_CMD_WAIT;
  item.wait_num_cycles = wait_num_cycles;
  finish_item(item);
endtask : body
