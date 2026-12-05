class hax_soc_env extends uvm_env;
  `uvm_component_utils(hax_soc_env)

  /* Agents */
  clk_agent m_clk_agent;
  virtual clk_if m_clk_vif;
  uvm_active_passive_enum m_clk_agent_active_passive;

  /* UVM Phases */
  extern function new(string name = "hax_soc_env", uvm_component parent = null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern function void end_of_elaboration_phase(uvm_phase phase);
  extern function void report_phase(uvm_phase phase);

  extern static function void configure(
    string env_path = "uvm_test_top.hax_soc_env",
    uvm_active_passive_enum clk_vif_active_passive = UVM_ACTIVE,
    virtual clk_if clk_vif = null
  );
endclass : hax_soc_env

/* UVM Functions */
function hax_soc_env::new(string name = "hax_soc_env", uvm_component parent = null);
  super.new(name, parent);
endfunction : new

function void hax_soc_env::build_phase(uvm_phase phase);
  super.build_phase(phase);

  `uvm_info(get_type_name(), "build_phase()", UVM_LOW);

  if (!uvm_config_db#(uvm_active_passive_enum)::get(this, "", "m_clk_vif_active_passive", m_clk_agent_active_passive)) begin
    `uvm_warning(ID_NO_CFG, "No configuration found for m_clk_vif_active_passive, defaulting to UVM_ACTIVE")
    m_clk_agent_active_passive = UVM_ACTIVE;
  end

  if (!uvm_config_db#(virtual clk_if)::get(this, "", "clk_vif", m_clk_vif)) begin
    `ERROR_NO_VIF(this, m_clk_vif);
    uvm_config_db#(virtual clk_if)::set(this, "m_clk_agent", "clk_vif", m_clk_vif);
  end

  m_clk_agent = clk_agent::type_id::create("clk_agent", this);
  m_clk_agent.clk_vif = m_clk_vif;

  m_clk_agent.cfg = clk_agent_cfg::type_id::create("clk_agent_cfg");
  m_clk_agent.cfg.is_active = m_clk_agent_active_passive;

  m_clk_agent.cfg.clk_period = '{magnitude: 100, unit: CLK_UNIT_MHZ};
endfunction : build_phase

function void hax_soc_env::connect_phase(uvm_phase phase);
  super.connect_phase(phase);
endfunction : connect_phase

function void hax_soc_env::end_of_elaboration_phase(uvm_phase phase);
  super.end_of_elaboration_phase(phase);
  `uvm_info(get_type_name(), "end_of_elaboration_phase()", UVM_LOW);
endfunction : end_of_elaboration_phase

function void hax_soc_env::report_phase(uvm_phase phase);
  super.report_phase(phase);
  `uvm_info(get_type_name(), "report_phase()", UVM_LOW)
endfunction : report_phase

/* hax_soc_env functions */
function void hax_soc_env::configure(
  string env_path = "uvm_test_top.hax_soc_env",
  uvm_active_passive_enum clk_vif_active_passive = UVM_ACTIVE,
  virtual clk_if clk_vif = null
);
  $display($sformatf("[%s] configure(%p)", $typename(hax_soc_env), clk_vif), UVM_LOW);
  uvm_config_db#(uvm_active_passive_enum)::set(
    uvm_root::get(),
    {env_path, ""},
    "m_clk_vif_active_passive",
    clk_vif_active_passive
  );
  if (clk_vif != null) begin
    uvm_config_db#(virtual clk_if)::set(
      uvm_root::get(),
      {env_path, ""},
      "clk_vif",
      clk_vif
    );
  end
endfunction : configure
