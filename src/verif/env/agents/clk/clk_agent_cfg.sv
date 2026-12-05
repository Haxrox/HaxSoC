class clk_agent_cfg extends uvm_object;
  `uvm_object_utils(clk_agent_cfg)

  uvm_active_passive_enum is_active     = UVM_ACTIVE;
  clk_period_t            clk_period    = '{magnitude: 100, unit: CLK_UNIT_MHZ};
  bit                     clk_init_en   = 1'b1;

  extern function new (string name = "clk_agent_cfg");
endclass : clk_agent_cfg

function clk_agent_cfg::new(string name = "clk_agent_cfg");
  super.new(name);
endfunction : new
