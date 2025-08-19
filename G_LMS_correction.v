`timescale 1ns / 1ps
module LMS_correction#(
    parameter sine_wave_BIT = 13,
    parameter Correct_times_gain_BIT = 7,
    parameter RESULT_BIT = 20
)
(
input wire clk,
input wire reset_delay_2,
input wire signed [12:0] sine_wave,
input wire signed [7:0]  Correct_times_gain,
output reg signed [12:0] sine_output_1,
output reg signed [12:0] sine_output_2
    );
    
    reg   signed [12:0]    In_storage_1;
    reg   signed [12:0]    In_storage_2;
    reg   signed [12:0]    In_storage_3;
    wire  signed [19:0]    result_wire; 
    
  always @(posedge clk or negedge reset_delay_2 ) begin
        if (!reset_delay_2) begin
            In_storage_1 <= 0 ;
            In_storage_2 <= 0 ;
            In_storage_3 <= 0 ;
            sine_output_1  <= 0 ;
            sine_output_2  <= 0 ;
        end else begin
              In_storage_1 <= sine_wave ;
              In_storage_2 <= In_storage_1 ;
              In_storage_3  <= In_storage_2 ;
              sine_output_1  <= In_storage_3 + ( result_wire + 2**11 >>> 12 ) ;
              sine_output_2  <= In_storage_3 + ( result_wire + 2**11 >>> 12 ) ;
        end
    end  
    
  Multiplier Multiplier_inst
(
    .clk           (clk),
    .reset_delay_2 (reset_delay_2),
    .SineWave      (sine_wave),
    .CorrectTimes  (Correct_times_gain),
    .Result        (result_wire)
);  
endmodule
