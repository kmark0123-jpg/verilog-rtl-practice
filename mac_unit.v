`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/24 15:31:40
// Design Name: 
// Module Name: mac_unit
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


module mac_unit(acc,clk,en,rst_n,a,b);
input clk,rst_n,en;
input [7:0] a,b;
output [17:0] acc;
reg [17:0] acc;

always@(posedge clk,negedge rst_n) begin
if(rst_n==0) acc <= 18'd0;
else if(en==1) acc <= acc + (a*b);
end
endmodule
