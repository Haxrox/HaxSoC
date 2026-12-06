class clk_driver extends uvm_driver #(clk_seq_item);
  `uvm_component_utils(clk_driver)

  clk_seq_item seq_item;
  virtual clk_if clk_vif;
  clk_agent_cfg cfg;

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern virtual function void build_phase(uvm_phase phase);
  extern virtual task run_phase(uvm_phase phase);

  /* Tasks */
  extern virtual task drive_item(input clk_seq_item item);
endclass : clk_driver

function clk_driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void clk_driver::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

task clk_driver::run_phase(uvm_phase phase);
  clk_vif.is_active = cfg.is_active;
  if (!clk_vif.set_clk_period(cfg.clk_period)) begin
    `uvm_fatal(get_type_name(), $sformatf("Failed to set clock period: %s", cfg.clk_period))
  end

  forever begin
    seq_item_port.get_next_item(seq_item);
    drive_item(seq_item);
    seq_item_port.item_done();
  end
endtask : run_phase

task clk_driver::drive_item(input clk_seq_item item);
  `uvm_info(get_type_name(), $sformatf("Driving item: %s\n", item.sprint()), UVM_HIGH);
  case (item.cmd)
    CLK_CMD_SET: begin
      void'(clk_vif.stop());
      if (!clk_vif.set_clk_period(item.clk_period)) begin
        `uvm_fatal(get_type_name(), $sformatf("Failed to set clock period: %s", item.clk_period));
      end
      void'(clk_vif.start());
      clk_vif.wait_cycles(1);
    end
    CLK_CMD_UNGATE: begin
      void'(clk_vif.start());
      clk_vif.wait_cycles(1);
    end
    CLK_CMD_GATE: begin
      void'(clk_vif.stop());
      clk_vif.wait_cycles(1);
    end
    CLK_CMD_WAIT: begin
      clk_vif.wait_cycles(item.wait_num_cycles);
    end
    default: begin
      `uvm_fatal(get_type_name(), $sformatf("Invalid command: %s", item.cmd.name()));
    end
  endcase
endtask : drive_item
