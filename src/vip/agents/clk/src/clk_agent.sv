class clk_agent extends uvm_agent;
  `uvm_component_utils(clk_agent)

  /* UVM Agent Components */
  uvm_sequencer #(clk_seq_item) sequencer;
  clk_driver driver;
  clk_monitor monitor;
  clk_agent_cfg cfg;

  virtual clk_if vif;

  /* UVM Phases */
  extern function new(string name = "clk_agent", uvm_component parent = null);
  extern virtual function void build_phase(uvm_phase phase);
  extern virtual function void connect_phase(uvm_phase phase);
endclass : clk_agent

function clk_agent::new(string name = "clk_agent", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void clk_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);

  monitor = clk_monitor::type_id::create("monitor", this);

  if (cfg.is_active == UVM_ACTIVE) begin
    sequencer  = clk_sequencer::type_id::create("sequencer", this);
    driver     = clk_driver::type_id::create("driver", this);
    driver.cfg = cfg;
    driver.vif = vif;
  end
endfunction : build_phase

function void clk_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (cfg.is_active == UVM_ACTIVE) begin
    driver.seq_item_port.connect(sequencer.seq_item_export);
  end
endfunction : connect_phase
