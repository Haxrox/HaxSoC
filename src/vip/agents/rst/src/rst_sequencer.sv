class rst_sequencer extends uvm_sequencer #(rst_seq_item);
  `uvm_component_utils(rst_sequencer)

  extern function new(string name, uvm_component parent);
endclass : rst_sequencer

function rst_sequencer::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new
