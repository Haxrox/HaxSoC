class clk_seq_item extends uvm_sequence_item;
  rand clk_cmd_e cmd;
  rand int unsigned wait_num_cycles;
  rand clk_period_t clk_period;

  `uvm_object_utils_begin(clk_seq_item)
    `uvm_field_enum(clk_cmd_e, cmd, UVM_ALL_ON)
    `uvm_field_int(wait_num_cycles, UVM_ALL_ON | UVM_DEC)
    `uvm_field_enum(clk_units_e, clk_period.unit, UVM_ALL_ON)
    `uvm_field_int(clk_period.magnitude, UVM_ALL_ON | UVM_DEC)
  `uvm_object_utils_end

  constraint clk_period_c {
    solve clk_period.unit before clk_period.magnitude;

    if (cmd == CLK_CMD_SET) {
      if (clk_period.unit inside {CLK_UNIT_PS, CLK_UNIT_NS, CLK_UNIT_MHZ}) {
        clk_period.magnitude inside {[1:1000]};
      } else if (clk_period.unit inside { CLK_UNIT_GHZ }) {
        clk_period.magnitude inside {[1:3]};
      } else {
        clk_period.magnitude == 500;
        clk_period.unit == CLK_UNIT_MHZ;
      }
    } else {
      clk_period.magnitude == 0;
      clk_period.unit == CLK_UNIT_MHZ;
    }
  }

  constraint wait_num_cycles_c {
    if (cmd != {CLK_CMD_WAIT}) {
      wait_num_cycles == 0;
    }
  }

  extern function new(string name = "clk_seq_item");
endclass : clk_seq_item

function clk_seq_item::new(string name = "clk_seq_item");
  super.new(name);
endfunction : new
