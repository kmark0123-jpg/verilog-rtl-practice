`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/22 18:13:48
// Design Name: 
// Module Name: tb_counter_4bit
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


module tb_counter_4bit;
reg clk;
reg rst_n;
reg en;
wire [3:0] cnt;

counter_4bit uut(
.clk(clk),
.rst_n(rst_n),
.en(en),
.cnt(cnt)
);

initial clk = 1'b0;
always #2 clk = ~clk;
initial begin
rst_n = 1'b0; en = 1'b1;
#16
rst_n = 1'b1;
#8 en = 1'b0;
#8 en = 1'b1;
#65 rst_n = 1'b0;
#8 rst_n =1'b1;
end

endmodule
