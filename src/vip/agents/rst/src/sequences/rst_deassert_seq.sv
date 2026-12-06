class rst_deassert_seq extends rst_base_seq;
  `uvm_object_utils(rst_deassert_seq)

  constraint cmd_c {
    cmd == RST_DEASSERT;
  }

  extern function new(string name = "rst_deassert_seq");
endclass : rst_deassert_seq

function rst_deassert_seq::new(string name = "rst_deassert_seq");
  super.new(name);
  this.cmd = RST_DEASSERT;
endfunction : new
