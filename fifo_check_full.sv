`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 02:32:12 PM
// Design Name: 
// Module Name: fifo_check_full
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fifo_check_full#(
    parameter   DEPTH = 16,
    localparam ADDR_WIDTH = $clog2(DEPTH) +1
)(
    input logic wen,
    input logic wclk,
    input logic wrst_n,
    output logic [ADDR_WIDTH-1:0] wptr,
    input logic [ADDR_WIDTH-1:0] rptr,
    output logic wr_full
    );

endmodule
