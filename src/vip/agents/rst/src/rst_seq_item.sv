class rst_seq_item extends uvm_sequence_item;
  rand rst_cmd_e cmd;
  rand rst_sync_mode_e sync_mode;

  `uvm_object_utils_begin(rst_seq_item)
    `uvm_field_enum(rst_cmd_e, cmd, UVM_ALL_ON)
    `uvm_field_enum(rst_sync_mode_e, sync_mode, UVM_ALL_ON)
  `uvm_object_utils_end

  extern function new(string name = "rst_seq_item");
endclass : rst_seq_item

function rst_seq_item::new(string name = "rst_seq_item");
  super.new(name);
endfunction
