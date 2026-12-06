class clk_driver extends uvm_driver #(clk_seq_item);
  `uvm_component_utils(clk_driver)

  clk_seq_item item;
  clk_agent_cfg cfg;

  virtual clk_if vif;

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern virtual task run_phase(uvm_phase phase);

  /* Tasks */
  extern virtual task drive(input clk_seq_item item);
endclass : clk_driver

function clk_driver::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

task clk_driver::run_phase(uvm_phase phase);
  vif.is_active = cfg.is_active;
  if (!vif.set_clk_period(cfg.clk_period)) begin
    `uvm_fatal(get_type_name(), $sformatf("Failed to set clock period: %s", cfg.clk_period))
  end

  forever begin
    seq_item_port.get_next_item(item);
    drive(item);
    seq_item_port.item_done();
  end
endtask : run_phase

task clk_driver::drive(input clk_seq_item item);
  `uvm_info(get_type_name(), $sformatf("Driving item: %s\n", item.sprint()), UVM_HIGH);
  case (item.cmd)
    CLK_CMD_SET: begin
      void'(vif.stop());
      if (!vif.set_clk_period(item.clk_period)) begin
        `uvm_fatal(get_type_name(), $sformatf("Failed to set clock period: %s", item.clk_period));
      end
      void'(vif.start());
      vif.wait_cycles(1);
    end
    CLK_CMD_UNGATE: begin
      void'(vif.start());
      vif.wait_cycles(1);
    end
    CLK_CMD_GATE: begin
      void'(vif.stop());
      vif.wait_cycles(1);
    end
    CLK_CMD_WAIT: begin
      vif.wait_cycles(item.wait_num_cycles);
    end
    default: begin
      `ERROR_BAD_CMD(this, item.cmd);
    end
  endcase
endtask : drive
