`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/06/19 17:42:14
// Design Name: 
// Module Name: Delaymodule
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


module Delaymodule(
input  wire clk,
input  wire reset_delay_2,
input  wire signed [12:0] A,
output reg  signed [12:0] B_1,
output reg  signed [12:0] B_2
 );
      
reg signed [12:0] delay_reg1;
reg signed [12:0] delay_reg2;
reg signed [12:0] delay_reg3;
reg signed [12:0] delay_reg4;
reg signed [12:0] delay_reg5;

    // 在时钟上升沿或复位时操作
    always @(posedge clk or negedge reset_delay_2 ) begin
        if (!reset_delay_2) begin
            delay_reg1 <= 0;  // 复位时清零
            delay_reg2 <= 0;
            delay_reg3 <= 0;
            delay_reg4 <= 0;
            delay_reg5 <= 0;
            B_1 <= 0;          // 复位时清零
            B_2 <= 0;
        end else begin
            delay_reg1 <= A;
            delay_reg2 <= delay_reg1;
            delay_reg3 <= delay_reg2;
            B_1 <= delay_reg3;
            B_2 <= delay_reg3;
        end
    end

endmodule
