class rst_driver extends uvm_driver#(rst_seq_item);
  `uvm_component_utils(rst_driver)

  /* Analysis Ports */
  uvm_analysis_port #(rst_seq_item) ap;

  /* UVM Components */
  virtual rst_if vif;
  rst_agent_cfg cfg;

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern virtual task run_phase(uvm_phase phase);

  /* Tasks */
  extern virtual task drive(input rst_seq_item item);
endclass : rst_driver

function rst_driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void rst_driver::build_phase(uvm_phase phase);
  super.build_phase(phase);

  ap = new("ap", this);
endfunction : build_phase

task rst_driver::run_phase(uvm_phase phase);
  rst_seq_item item;
  super.run_phase(phase);

  vif.is_active = cfg.is_active;
  vif.rst_mode  = cfg.rst_mode;

  forever begin
    seq_item_port.get_next_item(item);
    ap.write(item);
    drive(item);
    seq_item_port.item_done();
  end
endtask : run_phase

task rst_driver::drive(rst_seq_item item);
  `uvm_info(get_type_name(), $sformatf("Driving item: %s\n", item.sprint()), UVM_HIGH);

  case (item.cmd)
    RST_ASSERT: vif.assert_reset(item.sync_mode);
    RST_DEASSERT: vif.deassert_reset(item.sync_mode);
    RST_PULSE: begin
      vif.assert_reset(item.sync_mode);
      repeat (item.pulse_cycles) @(posedge vif.clk);
      vif.deassert_reset(item.sync_mode);
    end
    default: begin
      `ERROR_BAD_CMD(this, item.cmd);
    end
  endcase
endtask : drive
