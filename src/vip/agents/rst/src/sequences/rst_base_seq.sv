class rst_base_seq extends hax_cmd_seq_base #(rst_seq_item, rst_cmd_e);
  `uvm_object_utils(rst_base_seq)

  rand rst_sync_mode_e sync_mode;

  extern function new(string name = "rst_base_seq");
  extern virtual task configure_item(rst_seq_item item);
endclass : rst_base_seq

function rst_base_seq::new(string name = "rst_base_seq");
  super.new(name);
  this.sync_mode = RST_ASYNC;
endfunction : new

task rst_base_seq::configure_item(rst_seq_item item);
  if (!item.randomize() with {
    cmd       == local::cmd;
    sync_mode == local::sync_mode;
  }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize rst_seq_item")
  end
endtask : configure_item
