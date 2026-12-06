class clk_exploration_seq extends hax_cmd_seq_base #(clk_seq_item, clk_cmd_e);
  `uvm_object_utils(clk_exploration_seq)

  rand int unsigned num_steps;

  extern function new(string name = "clk_exploration_seq");
  extern virtual task configure_item(clk_seq_item item);
  extern virtual task body();
endclass : clk_exploration_seq

function clk_exploration_seq::new(string name = "clk_exploration_seq");
  super.new(name);
endfunction : new

task clk_exploration_seq::configure_item(clk_seq_item item);
  if (!item.randomize() with {
    solve cmd before wait_num_cycles;
    cmd dist {
      CLK_CMD_SET       := 10,
      CLK_CMD_GATE      := 1,
      CLK_CMD_UNGATE    := 10,
      CLK_CMD_WAIT      := 5
    };

    if (cmd == CLK_CMD_WAIT) {
      wait_num_cycles inside {[0:10]};
    }
  }) begin
    `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_item")
  end
endtask : configure_item

task clk_exploration_seq::body();
  repeat (num_steps) begin
    super.body();
  end
endtask : body
