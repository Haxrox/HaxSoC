class rst_agent extends uvm_agent;
  `uvm_component_utils(rst_agent)

  /* UVM Agent Components */
  uvm_sequencer #(rst_seq_item) sequencer;
  rst_driver driver;
  rst_monitor monitor;
  rst_agent_cfg cfg;

  virtual rst_if vif;

  /* UVM Phases */
  extern function new(string name = "rst_agent", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
endclass : rst_agent

function rst_agent::new(string name = "rst_agent", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void rst_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);
  monitor = rst_monitor::type_id::create("monitor", this);

  if (cfg.is_active) begin
    sequencer  = rst_sequencer::type_id::create("sequencer", this);
    driver     = rst_driver::type_id::create("driver", this);
    driver.cfg = cfg;
    driver.vif = vif;
  end
endfunction : build_phase

function void rst_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (cfg.is_active == UVM_ACTIVE) begin
    driver.seq_item_port.connect(sequencer.seq_item_export);
  end
endfunction : connect_phase
