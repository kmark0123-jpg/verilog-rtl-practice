`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/24 15:37:00
// Design Name: 
// Module Name: tb_mac_unit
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


module tb_mac_unit;
reg clk,rst_n,en;
reg [7:0] a,b;
wire [17:0] acc;

mac_unit uut(
.clk(clk),
.rst_n(rst_n),
.en(en),
.a(a),
.b(b),
.acc(acc)
);

initial clk = 1'b0;
always #10 clk = ~clk;

initial begin
rst_n= 1'b0;
en = 1'b1; a= 8'b10110011; b= 8'b11010011;
#100;
rst_n = 1'b1;
#20 a = 8'b10001111; b= 8'b01110001;
#20 a= 8'b11111111; b= 8'b11111111;
#20 a = 8'b10010011; b= 8'b11110000;
#20 en = 1'b0; a= 8'b11110011; b= 8'b11110001;
#40
$finish;
end



endmodule
