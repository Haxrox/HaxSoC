class rst_pulse_seq extends rst_base_seq;
  `uvm_object_utils(rst_pulse_seq)

  constraint cmd_c {
    cmd == RST_PULSE;
  }

  extern function new(string name = "rst_pulse_seq");
endclass : rst_pulse_seq

function rst_pulse_seq::new(string name = "rst_pulse_seq");
  super.new(name);
  this.cmd = RST_PULSE;
endfunction : new
