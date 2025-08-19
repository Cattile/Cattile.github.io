`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/06/24 09:44:26
// Design Name: 
// Module Name: abs_division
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


module Abs_Value (
    input  wire clk,
    input  wire reset_delay_2, 
    input  wire signed [12:0] data_in,
    output reg  signed [12:0] abs_out
);
      
    always @( posedge clk or negedge reset_delay_2 ) begin
        if ( !reset_delay_2 ) begin
               abs_out <= 0 ;
        end else if (data_in < 0) begin
               abs_out <= -data_in;
        end else begin
               abs_out <= data_in;
        end
     end
     
endmodule
