class clk_agent extends uvm_agent;
  `uvm_component_utils(clk_agent)

  /* UVM Agent Components */
  uvm_sequencer #(clk_seq_item) clk_sequencer;
  clk_driver clk_driver;
  clk_monitor clk_monitor;
  clk_agent_cfg cfg;

  virtual clk_if clk_vif;

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern virtual function void build_phase(uvm_phase phase);
  extern virtual function void connect_phase(uvm_phase phase);
endclass : clk_agent

function clk_agent::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void clk_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  clk_monitor = clk_monitor::type_id::create("clk_monitor", this);

  if (cfg.is_active == UVM_ACTIVE) begin
    clk_sequencer = clk_sequencer::type_id::create("clk_sequencer", this);
    clk_driver    = clk_driver::type_id::create("clk_driver", this);
    clk_driver.cfg = cfg;
    clk_driver.clk_vif = clk_vif;
  end
endfunction : build_phase

function void clk_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (cfg.is_active == UVM_ACTIVE) begin
    clk_driver.seq_item_port.connect(clk_sequencer.seq_item_export);
  end
endfunction : connect_phase
