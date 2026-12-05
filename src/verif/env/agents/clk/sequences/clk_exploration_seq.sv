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
  int unsigned clk_period_magnitude;

  repeat (num_steps) begin
    req = clk_seq_item::type_id::create("req");
    start_item(req);
    if (!req.randomize() with {
      solve cmd before wait_num_cycles;
      cmd dist {
        CLK_CMD_SET       := 10,
        CLK_CMD_GATE      := 1,
        CLK_CMD_UNGATE    := 10,
        CLK_CMD_WAIT      := 5
      };

      if (cmd inside {CLK_CMD_SET, CLK_CMD_GATE, CLK_CMD_UNGATE}) {
        wait_num_cycles == 0;
        clk_period.magnitude == 0;
      } else if (cmd inside {CLK_CMD_WAIT}) {
        wait_num_cycles inside {[0:10]};
      }
    }) begin
      `uvm_fatal(get_type_name(), "Failed to randomize clk_seq_item");
    end
    finish_item(req);
  end
endtask : body
