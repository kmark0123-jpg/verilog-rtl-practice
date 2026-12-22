`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/22 18:02:57
// Design Name: 
// Module Name: counter_4bit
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


module counter_4bit(en,rst_n,cnt,clk);
input clk,en,rst_n;
output [3:0] cnt;
reg [3:0] cnt;

always@(posedge clk, negedge rst_n) begin
if(rst_n==0) cnt <= 4'b0000;
else if(en==1) cnt <= cnt + 4'b0001;
end


endmodule
