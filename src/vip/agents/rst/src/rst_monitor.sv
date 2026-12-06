class rst_monitor extends uvm_monitor;
  `uvm_component_utils(rst_monitor)

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);
endclass : rst_monitor

function rst_monitor::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void rst_monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

task rst_monitor::run_phase(uvm_phase phase);

endtask : run_phase
