/*
 * input wire (DUT input) -> inout (if used bidirectional) or logic (if only driven)
 * output var (DUT output -> ref logic)
 * VIP Connections: most are bidirectional, so use inout
 */
inout clk,
inout clk_en,
inout rst_n

// input logic clk,
// input logic clk_en,
// input logic rst_n
