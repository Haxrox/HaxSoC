class clk_wait_seq extends hax_cmd_seq_base #(clk_seq_item, clk_cmd_e);
  `uvm_object_utils(clk_wait_seq)

  rand int unsigned wait_num_cycles;

  constraint cmd_c {
    cmd == CLK_CMD_WAIT;
  }

  constraint wait_num_cycles_c {
    wait_num_cycles inside {[0:10]};
  }

  extern function new(string name = "clk_wait_seq");
  extern virtual task configure_item(clk_seq_item item);
endclass : clk_wait_seq

function clk_wait_seq::new(string name = "clk_wait_seq");
  super.new(name);
  this.cmd             = CLK_CMD_WAIT;
  this.wait_num_cycles = 1;
endfunction : new

task clk_wait_seq::configure_item(clk_seq_item item);
  if (!item.randomize() with {
    cmd             == local::cmd;
    wait_num_cycles == local::wait_num_cycles;
  }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_item")
  end
endtask : configure_item
