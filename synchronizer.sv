`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/13/2026 02:31:24 PM
// Design Name: 
// Module Name: synchronizer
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


module synchronizer#(
    parameter DATA_WIDTH = 5
)(
    input clk,rst_n,
    input logic [DATA_WIDTH-1:0] ip,
    output logic [DATA_WIDTH-1:0]op
    );

    reg [DATA_WIDTH-1:0]sync_pipe = 1'b0;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)begin
            sync_pipe = 1'b0;
            op = 1'b0;
        end else begin
            sync_pipe <= ip;
            op <= sync_pipe;
        end
    end

endmodule
