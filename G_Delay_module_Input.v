`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/29 20:56:13
// Design Name: 
// Module Name: Delay_module_Input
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


module Delay_module_Input(
input  wire clk,
input  wire reset_delay_2,
input  wire signed [12:0] SineInput,
output reg  signed [12:0] SineOutput
    );

always @( posedge clk or negedge reset_delay_2 ) begin
    if ( !reset_delay_2 ) begin
       SineOutput <= 0 ;
    end else begin 
       SineOutput <= SineInput ;
    end
end 

endmodule
