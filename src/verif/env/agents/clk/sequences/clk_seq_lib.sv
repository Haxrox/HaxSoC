class clk_seq_lib extends uvm_sequence_library #(clk_seq_item);
  `uvm_object_utils(clk_seq_lib)
  `uvm_sequence_library_utils(clk_seq_lib)

  extern function new(string name = "clk_seq_lib");
endclass : clk_seq_lib

function clk_seq_lib::new(string name = "clk_seq_lib");
  super.new(name);
  add_typewide_sequences({
    // clk_set_period_seq::get_type(),
    clk_gate_seq::get_type(),
    clk_ungate_seq::get_type(),
    clk_wait_seq::get_type()
  });
  init_sequence_library();
endfunction
