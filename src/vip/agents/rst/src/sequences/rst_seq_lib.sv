class rst_seq_lib extends uvm_sequence_library #(rst_seq_item);
  `uvm_object_utils(rst_seq_lib)
  `uvm_sequence_library_utils(rst_seq_lib)

  extern function new(string name = "rst_seq_lib");
endclass : rst_seq_lib

function rst_seq_lib::new(string name = "rst_seq_lib");
  super.new(name);
  add_typewide_sequences({
    rst_assert_seq::get_type(),
    rst_deassert_seq::get_type(),
    rst_pulse_seq::get_type()
  });
  init_sequence_library();
endfunction
