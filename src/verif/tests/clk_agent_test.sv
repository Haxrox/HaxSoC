class clk_agent_test extends hax_soc_base_test;
  `uvm_component_utils(clk_agent_test)

  extern function new(string name = "clk_agent_test", uvm_component parent = null);
  extern task run_phase(uvm_phase phase);

endclass : clk_agent_test

function clk_agent_test::new(string name = "clk_agent_test", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

task clk_agent_test::run_phase(uvm_phase phase);
  clk_seq_lib seq_lib;

  super.run_phase(phase);
  phase.raise_objection(this);

  seq_lib = clk_seq_lib::type_id::create("seq_lib");
  seq_lib.selection_mode   = UVM_SEQ_LIB_RAND;
  seq_lib.min_random_count = 5;
  seq_lib.max_random_count = 15;
  if (!seq_lib.randomize()) begin
    `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_lib")
  end
  seq_lib.start(m_hax_soc_env.m_clk_agent.clk_sequencer);

  phase.drop_objection(this);
endtask : run_phase
