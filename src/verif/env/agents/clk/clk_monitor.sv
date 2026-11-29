class clk_monitor extends uvm_monitor;
  `uvm_component_utils(clk_monitor)

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);
endclass : clk_monitor

function clk_monitor::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void clk_monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

task clk_monitor::run_phase(uvm_phase phase);

endtask : run_phase
