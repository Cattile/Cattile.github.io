`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/06/24 15:46:15
// Design Name: 
// Module Name: LMS_correction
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


module LMSCorrectionAve(
input  wire clk,
input  wire reset_delay_2,
input  wire signed [12:0] sine_wave,
input  wire signed [12:0] Correct_times,
output reg  signed [12:0] sine_output
    );

    
    reg signed [12:0]    In_storage_1;
    reg signed [12:0]    In_storage_2;
  
  always @(posedge clk or negedge reset_delay_2 ) begin
        if (!reset_delay_2) begin
            In_storage_1 <= 0 ; 
            In_storage_2 <= 0 ;
            sine_output <= 0 ;
        end else begin
             In_storage_1 <= sine_wave ;
             In_storage_2 <= In_storage_1 ;
             sine_output  <= In_storage_2 + Correct_times;
        end
    end
    
endmodule
