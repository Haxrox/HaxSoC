class rst_pulse_seq extends rst_base_seq;
  `uvm_object_utils(rst_pulse_seq)

  rand int unsigned pulse_cycles;

  constraint cmd_c {
    cmd == RST_PULSE;
  }

  constraint pulse_cycles_c {
    pulse_cycles inside {[0:`RST_MAX_PULSE_CYCLES]};
  }

  extern function new(string name = "rst_pulse_seq");
  extern virtual task configure_item(rst_seq_item item);
endclass : rst_pulse_seq

function rst_pulse_seq::new(string name = "rst_pulse_seq");
  super.new(name);
  this.cmd = RST_PULSE;
endfunction : new

task rst_pulse_seq::configure_item(rst_seq_item item);
  if (!item.randomize() with {
    cmd          == local::cmd;
    sync_mode    == local::sync_mode;
    pulse_cycles == local::pulse_cycles;
  }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize rst_seq_item")
  end
endtask : configure_item
