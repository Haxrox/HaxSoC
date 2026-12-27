class rst_agent extends uvm_agent;
  `uvm_component_utils(rst_agent)

  /* UVM Agent Components */
  uvm_sequencer #(rst_seq_item) sequencer;
  rst_driver driver;
  rst_monitor monitor;
  rst_agent_cfg cfg;

  virtual rst_if vif;
  hax_printer #(rst_seq_item) printer;

  /* Analysis Ports */
  uvm_analysis_port #(rst_seq_item) exp_ap;
  uvm_analysis_port #(rst_seq_item) obs_ap;

  /* UVM Phases */
  extern function new(string name = "rst_agent", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);

  /* Functions */
  extern function bit printer_enabled();
endclass : rst_agent

function bit rst_agent::printer_enabled();
  return (cfg.printer_enabled && cfg.printer_verbosity != UVM_NONE);
endfunction : printer_enabled

function rst_agent::new(string name = "rst_agent", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void rst_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);
  monitor = rst_monitor::type_id::create("monitor", this);
  monitor.cfg = cfg;
  monitor.vif = vif;

  obs_ap = new("obs_ap", this);
  exp_ap = new("exp_ap", this);

  if (cfg.is_active == UVM_ACTIVE) begin
    sequencer  = rst_sequencer::type_id::create("sequencer", this);
    driver     = rst_driver::type_id::create("driver", this);
    driver.cfg = cfg;
    driver.vif = vif;
  end

  if (printer_enabled()) begin
    printer = hax_printer #(rst_seq_item)::type_id::create("printer", this);
    printer.verbosity = cfg.printer_verbosity;
  end
endfunction : build_phase

function void rst_agent::connect_phase(uvm_phase phase);
  super.connect_phase(phase);

  if (driver != null) begin
    driver.seq_item_port.connect(sequencer.seq_item_export);
  end

  monitor.ap.connect(obs_ap);
  driver.ap.connect(exp_ap);

  if (printer != null) begin
    obs_ap.connect(printer.analysis_export);
    exp_ap.connect(printer.analysis_export);
  end
endfunction : connect_phase
