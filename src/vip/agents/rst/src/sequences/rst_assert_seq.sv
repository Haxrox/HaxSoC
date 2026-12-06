class rst_assert_seq extends rst_base_seq;
  `uvm_object_utils(rst_assert_seq)

  constraint cmd_c {
    cmd == RST_ASSERT;
  }

  extern function new(string name = "rst_assert_seq");
endclass : rst_assert_seq

function rst_assert_seq::new(string name = "rst_assert_seq");
  super.new(name);
  this.cmd = RST_ASSERT;
endfunction : new
