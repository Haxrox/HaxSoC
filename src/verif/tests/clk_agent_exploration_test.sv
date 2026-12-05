class clk_agent_exploration_test extends hax_soc_base_test;
  `uvm_component_utils(clk_agent_exploration_test)

  extern function new(string name = "clk_agent_exploration_test", uvm_component parent = null);
  extern task run_phase(uvm_phase phase);

endclass : clk_agent_exploration_test

function clk_agent_exploration_test::new(string name = "clk_agent_exploration_test", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

task clk_agent_exploration_test::run_phase(uvm_phase phase);
  clk_exploration_seq seq;

  super.run_phase(phase);
  phase.raise_objection(this);

  seq = clk_exploration_seq::type_id::create("seq");
  if (!seq.randomize() with { num_steps inside {[10:50]}; }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize clk_exploration_seq")
  end

  `uvm_info(get_type_name(), $sformatf("Starting clk_exploration_seq with %0d steps", seq.num_steps), UVM_LOW);
  seq.start(m_hax_soc_env.m_clk_agent.clk_sequencer);

  phase.drop_objection(this);
endtask : run_phase
