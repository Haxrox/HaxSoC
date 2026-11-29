class clk_seq_item extends uvm_sequence_item;
  `uvm_object_utils(clk_seq_item)

  rand clk_cmd_e cmd;
  rand int unsigned wait_num_cycles;
  rand int unsigned period_ps;
  realtime clk_period;

  constraint clk_period_c {
    period_ps > 0;
    period_ps inside {[10:10000]};
  }

  constraint wait_num_cycles_c {
    wait_num_cycles inside {[0:10]};
  }

  extern function new(string name = "clk_seq_item");
  extern function void post_randomize();
endclass : clk_seq_item

function clk_seq_item::new(string name = "clk_seq_item");
  super.new(name);
endfunction : new

function void clk_seq_item::post_randomize();
  super.post_randomize();
  clk_period = period_ps * 1ps;
endfunction : post_randomize
