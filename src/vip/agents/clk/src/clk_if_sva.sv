interface clk_if_sva
  import uvm_pkg::*;
#(
  parameter string NAME = "clk_if_sva"
) (
  input logic clk,
  input logic clk_out,
  input logic clk_en,
  input logic is_active,
  input bit checks_enable
);
  `include "uvm_macros.svh"

  always_comb begin
    if (checks_enable) begin
      a_clkout_known: assert (!$isunknown(clk_out))
        else `uvm_error(NAME, $sformatf("clk_out is unknown (%b) at time %0t", clk_out, $time));
    end
  end

  property p_no_pulse_when_gated;
    @(posedge clk) disable iff (!checks_enable)
      (!clk_en) |-> (clk_out === 1'b0);
  endproperty : p_no_pulse_when_gated

  a_no_pulse_when_gated: assert property (p_no_pulse_when_gated)
    else `uvm_error(NAME, $sformatf("clk_out pulsed/not low while gated at time %0t", $time));
endinterface : clk_if_sva
