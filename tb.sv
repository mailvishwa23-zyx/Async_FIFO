`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 09:35:49 PM
// Design Name: 
// Module Name: tb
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

module tb_;

localparam int CLK1_DURATION = 10;
localparam int CLK2_DURATION = 20;

localparam int DATA_WIDTH = 8;
localparam int DEPTH      = 1024;

logic [DATA_WIDTH-1:0] wdata;
logic                  wen;
logic                  wclk = 1'b0;
logic                  wrst_n;
logic [DATA_WIDTH-1:0] rdata;
logic                  rden;
logic                  rclk = 1'b0;
logic                  rrst_n;
logic                  wr_full;
logic                  rd_empty;

top #(
    .DATA_WIDTH (DATA_WIDTH),
    .DEPTH      (DEPTH)
) u_top (
    .wdata    (wdata),
    .wen      (wen),
    .wclk     (wclk),
    .wrst_n   (wrst_n),
    .rdata    (rdata),
    .rden     (rden),
    .rclk     (rclk),
    .rrst_n   (rrst_n),
    .wr_full  (wr_full),
    .rd_empty (rd_empty)
);


always #(CLK1_DURATION/2) wclk <= ~wclk;
always #(CLK2_DURATION/2) rclk <= ~rclk;

initial begin
    wdata = 1'b0;
    rrst_n = 1'b0;
    wrst_n = 1'b0;

    #5;

    rrst_n = 1'b1;
    wrst_n = 1'b1;

    #15

    wdata = 8'b10101010;
    wen = 1'b1;
    rden = 1'b0;

    #CLK1_DURATION;

    rden = 1'b0;

    

end

endmodule
