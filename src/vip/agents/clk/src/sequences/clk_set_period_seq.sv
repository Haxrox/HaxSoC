class clk_set_period_seq extends hax_cmd_seq_base #(clk_seq_item, clk_cmd_e);
  `uvm_object_utils(clk_set_period_seq)

  clk_period_t clk_period;

  constraint cmd_c {
    cmd == CLK_CMD_SET;
  }

  extern function new(string name = "clk_set_period_seq");
  extern virtual task configure_item(clk_seq_item item);
endclass : clk_set_period_seq

function clk_set_period_seq::new(string name = "clk_set_period_seq");
  super.new(name);
  this.cmd        = CLK_CMD_SET;
  this.clk_period = '{magnitude: 0, unit: CLK_UNIT_MHZ};
endfunction : new

task clk_set_period_seq::configure_item(clk_seq_item item);
  if (clk_period.magnitude != 0) begin
    if (!item.randomize() with {
      cmd        == local::cmd;
      clk_period == local::clk_period;
    }) begin
      `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_item")
    end
  end else begin
    super.configure_item(item);
  end
endtask : configure_item
