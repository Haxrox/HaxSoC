class clk_seq_item extends uvm_sequence_item;
  `uvm_object_utils(clk_seq_item)

  rand clk_cmd_e cmd;
  rand int unsigned wait_num_cycles;
  rand int unsigned period_ns;
  realtime clk_period;

  constraint clk_period_c {
    period_ns inside {[1:1000]};
  }

  constraint wait_num_cycles_c {
    wait_num_cycles inside {[0:100]};
  }

  extern function new(string name = "clk_seq_item");
  extern function void post_randomize();
endclass : clk_seq_item

function clk_seq_item::new(string name = "clk_seq_item");
  super.new(name);
endfunction : new

function void clk_seq_item::post_randomize();
  super.post_randomize();
  clk_period = period_ns * 1ns;
endfunction : post_randomize
