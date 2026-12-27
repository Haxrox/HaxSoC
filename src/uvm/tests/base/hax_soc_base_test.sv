class hax_soc_base_test extends uvm_test;
  `uvm_component_utils(hax_soc_base_test)

  /* UVM Environment */
  hax_soc_env m_hax_soc_env;

  /* Sequences */
  clk_ungate_seq m_clk_ungate_seq;
  rst_pulse_seq m_rst_pulse_seq;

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

  m_clk_ungate_seq = clk_ungate_seq::type_id::create("clk_ungate_seq");
  m_rst_pulse_seq = rst_pulse_seq::type_id::create("rst_pulse_seq");

  if (!m_rst_pulse_seq.randomize() with {
    pulse_cycles >= 1;
  }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize rst_pulse_seq")
  end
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

  phase.raise_objection(this);
  m_clk_ungate_seq.start(m_hax_soc_env.m_clk_agent.sequencer);
  m_rst_pulse_seq.start(m_hax_soc_env.m_rst_agent.sequencer);
  phase.drop_objection(this);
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
