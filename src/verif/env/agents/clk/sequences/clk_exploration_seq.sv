class clk_exploration_seq extends uvm_sequence #(clk_seq_item);
  `uvm_object_utils(clk_exploration_seq)

  rand int unsigned num_steps;

  extern function new(string name = "clk_exploration_seq");
  extern virtual task body();
endclass : clk_exploration_seq

function clk_exploration_seq::new(string name = "clk_exploration_seq");
  super.new(name);
endfunction : new

task clk_exploration_seq::body();
  repeat (num_steps) begin
    req = clk_seq_item::type_id::create("req");
    start_item(req);
    if (!req.randomize() with {
      cmd dist {
        CLK_CMD_SET       := 5,
        CLK_CMD_GATE      := 2,
        CLK_CMD_UNGATE    := 3,
        CLK_CMD_WAIT      := 1
      };
      wait_num_cycles inside {[0:10]};
      period_ps inside {[10:10000]};
    }) begin
      `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_item")
    end
    finish_item(req);
  end
endtask : body
