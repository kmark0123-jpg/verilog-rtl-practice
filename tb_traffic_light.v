`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/23 21:07:13
// Design Name: 
// Module Name: tb_traffic_light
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


module tb_traffic_light;
reg clk;
reg rst_n;
wire red,yellow,green;

traffic_light uut(
.rst_n(rst_n),
.clk(clk),
.red(red),
.yellow(yellow),
.green(green)
);

initial clk = 1'b0;
always #10 clk = ~clk;

initial begin
rst_n= 1'b0;
#100;
rst_n = 1'b1;
#220;
$finish;
end
endmodule
