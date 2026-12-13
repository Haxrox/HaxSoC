class hax_soc_base_test extends uvm_test;
  `uvm_component_utils(hax_soc_base_test)

  hax_soc_env m_hax_soc_env;

  extern function new(string name = "hax_soc_base_test", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void end_of_elaboration_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);
  extern function void extract_phase(uvm_phase phase);

endclass : hax_soc_base_test;

function hax_soc_base_test::new(string name = "hax_soc_base_test", uvm_component parent = null);
  super.new(name, parent);
endfunction

function void hax_soc_base_test::build_phase(uvm_phase phase);
  super.build_phase(phase);
  m_hax_soc_env = hax_soc_env::type_id::create("hax_soc_env", this);
endfunction

function void hax_soc_base_test::end_of_elaboration_phase(uvm_phase phase);
  super.end_of_elaboration_phase(phase);
  `uvm_info(get_type_name(), "end_of_elaboration_phase()", UVM_LOW)
  uvm_resource_pool::get().dump();
  uvm_top.print_topology();
  this.print_config();
endfunction : end_of_elaboration_phase

task hax_soc_base_test::run_phase(uvm_phase phase);
  super.run_phase(phase);
  `uvm_info(get_type_name(), "run_phase()", UVM_LOW)
endtask

function void hax_soc_base_test::extract_phase(uvm_phase phase);
  super.extract_phase(phase);
endfunction : extract_phase

function void hax_soc_base_test::report_phase(uvm_phase phase);
  super.report_phase(phase);
  `uvm_info(get_type_name(), "report_phase()", UVM_LOW)
  uvm_resource_pool::get().dump();
  uvm_top.print_topology();
  this.print_config();
endfunction : report_phase
