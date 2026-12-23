`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/23 20:50:09
// Design Name: 
// Module Name: traffic_light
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


module traffic_light(rst_n,clk,red,yellow,green);
input clk,rst_n;
output red,yellow,green;
reg [1:0] state;
reg [2:0] cnt;
reg red,yellow,green;

always@(posedge clk,negedge rst_n) begin
if(rst_n==0) begin
cnt <= 3'b000;
state <= 2'b00;
end
else begin
  case(state)
  2'b00 : begin
  if(cnt==3'b100) begin state <= 2'b01;
                        cnt <= 3'b000;
  end
  else begin cnt <= cnt + 3'b001; end
  end
  2'b01 : begin
  if(cnt==3'b011) begin state <= 2'b10;
                        cnt <= 3'b000;
  end
  else begin cnt <= cnt + 3'b001; end
  end
  2'b10 : begin
   if(cnt==3'b001) begin state <= 2'b00;
                        cnt <= 3'b000;
  end
  else begin cnt <= cnt + 3'b001; end
  end
  default : begin
  state <= 2'b00;
  cnt <= 3'b000;
  end
 endcase
 end
 end
 
 always@(*) begin
 if(state==2'b00) begin red = 1'b1;
 end
 else red = 1'b0;
 if(state==2'b01) begin green = 1'b1;
 end
 else green = 1'b0;
 if(state==2'b10) begin yellow = 1'b1;
 end
 else yellow = 1'b0;
end  
endmodule
