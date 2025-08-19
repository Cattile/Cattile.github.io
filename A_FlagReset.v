`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/06/20 09:14:37
// Design Name: 
// Module Name: Flag_reset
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


module FlagReset(
input wire  clk,
input wire  reset_delay_2,
input wire  FlagChannelDone1,
input wire  FlagChannelDone2,
output reg  FlagComDone
);

    always@(posedge clk or negedge reset_delay_2)begin
           if (!reset_delay_2)begin
              FlagComDone <= 1'b0 ;
           end else if (FlagChannelDone2 ) begin
              FlagComDone <= 1'b1 ;
           end else begin
              FlagComDone <= 0 ;
           end
    end



endmodule
