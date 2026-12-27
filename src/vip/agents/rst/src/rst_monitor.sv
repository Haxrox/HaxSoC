class rst_monitor extends uvm_monitor;
  `uvm_component_utils(rst_monitor)

  /* Analysis Ports */
  uvm_analysis_port #(rst_seq_item) ap;

  /* UVM Components */
  rst_agent_cfg cfg;
  virtual rst_if vif;

  /* UVM Phases */
  extern function new(string name, uvm_component parent);
  extern function void build_phase(uvm_phase phase);
  extern task run_phase(uvm_phase phase);
endclass : rst_monitor

function rst_monitor::new(string name, uvm_component parent);
  super.new(name, parent);
endfunction : new

function void rst_monitor::build_phase(uvm_phase phase);
  super.build_phase(phase);

  ap = new("ap", this);
endfunction : build_phase

task rst_monitor::run_phase(uvm_phase phase);
  rst_seq_item tr;
  int unsigned pulses;
  bit asserted_rst;

  super.run_phase(phase);

  forever begin
    tr = rst_seq_item::type_id::create("rst_tr");
    pulses = 0;
    asserted_rst = (cfg.rst_mode == RST_ACTIVE_HIGH);

    case (cfg.rst_mode)
      RST_ACTIVE_LOW: begin
        @(negedge vif.rst_out);
      end
      RST_ACTIVE_HIGH: begin
        @(posedge vif.rst_out);
      end
      default: begin
        `ERROR_BAD_MODE(this, cfg.rst_mode)
      end
    endcase

    tr.cmd = vif.rst_out == asserted_rst ? RST_ASSERT : RST_DEASSERT;
    tr.sync_mode = vif.clk ? RST_SYNC : RST_ASYNC;

    ap.write(tr);
  end
endtask : run_phase
