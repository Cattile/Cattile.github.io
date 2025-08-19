`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/08/16 21:07:56
// Design Name: 
// Module Name: Delaymodule_3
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


module DelaymoduleAve(
input  wire clk,
input  wire reset_delay_2,
input  wire signed [12:0] A,
output reg  signed [12:0] B
 );
 
    reg signed [12:0] delay_reg1;
    reg signed [12:0] delay_reg2;

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            delay_reg1 <= 0; 
            delay_reg2 <= 0; 
            B <= 0;          
        end else begin
            delay_reg1 <= A;
            delay_reg2 <= delay_reg1;
            B <= delay_reg2;
        end
    end

endmodule