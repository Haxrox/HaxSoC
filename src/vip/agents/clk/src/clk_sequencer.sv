class clk_sequencer extends uvm_sequencer #(clk_seq_item);
  `uvm_component_utils(clk_sequencer)

  extern function new(string name, uvm_component parent);

endclass : clk_sequencer

function clk_sequencer::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new
