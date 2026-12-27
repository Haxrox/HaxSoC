class rst_agent_cfg extends uvm_object;
  `uvm_object_utils(rst_agent_cfg)

  uvm_active_passive_enum is_active = UVM_ACTIVE;
  rst_mode_e rst_mode               = RST_ACTIVE_LOW;
  rst_sync_mode_e sync_mode         = RST_SYNC;

  bit printer_enabled               = 1;
  uvm_verbosity printer_verbosity   = UVM_NONE;

  int unsigned max_pulse_cycles     = `RST_MAX_PULSE_CYCLES;

  extern function new(string name = "rst_agent_cfg");
endclass : rst_agent_cfg

function rst_agent_cfg::new(string name = "rst_agent_cfg");
  super.new(name);
endfunction
