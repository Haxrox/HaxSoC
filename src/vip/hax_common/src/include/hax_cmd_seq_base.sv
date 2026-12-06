class hax_cmd_seq_base #(
  type ITEM_T = uvm_sequence_item,
  type CMD_T  = int
) extends uvm_sequence #(ITEM_T);

  rand CMD_T cmd;

  extern function new(string name = "hax_cmd_seq_base");
  extern virtual task configure_item(ITEM_T item);
  extern virtual task body();
endclass : hax_cmd_seq_base

function hax_cmd_seq_base::new(string name = "hax_cmd_seq_base");
  super.new(name);
endfunction : new

task hax_cmd_seq_base::configure_item(ITEM_T item);
  if (!item.randomize() with { cmd == local::cmd; }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize sequence item")
  end
endtask : configure_item

task hax_cmd_seq_base::body();
  ITEM_T item;
  item = ITEM_T::type_id::create("item");

  start_item(item);
  configure_item(item);
  finish_item(item);
endtask : body
