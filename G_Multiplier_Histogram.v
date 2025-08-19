`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/05 19:51:43
// Design Name: 
// Module Name: Multiplier_Histogram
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


module Multiplier_Histogram(
input wire clk,
input wire reset_delay_2,
input wire [12:0] MaxValue,
input wire FlagMul,
output reg [12:0] BoundaryValue
    );
      
reg [17:0] BoundaryValue_sum;
reg [4:0]  count;
integer i ;
reg [17:0] MulBuffer [4:0] ;
always @ ( posedge clk or negedge reset_delay_2 ) begin
    if ( !reset_delay_2 ) begin
       count <= 0 ;
       for ( i = 0 ; i < 5 ; i = i + 1 ) begin
            MulBuffer[i] <= 0 ;
       end
    end else if ( FlagMul ) begin 
       count <= count + 1;
       for ( i = 0 ; i < 5 ; i = i + 1 ) begin
            if ( count[i] == 0 ) begin
                MulBuffer[i] <= 0 ;
            end else begin
                MulBuffer[i] <= MaxValue << i ;
            end
       end  
    end else if ( !FlagMul ) begin
       count <= 0 ;
       for ( i = 0 ; i < 5 ; i = i + 1 ) begin
            if ( count[i] == 0 ) begin
                MulBuffer[i] <= 0 ;
            end 
       end
    end             
end

always @ ( posedge clk or negedge reset_delay_2 ) begin
    if ( !reset_delay_2 ) begin
       BoundaryValue_sum <= 0 ;
       BoundaryValue <= 0 ;
    end else begin 
       BoundaryValue_sum <= MulBuffer[0] + MulBuffer[1] + MulBuffer[2] + MulBuffer[3] + MulBuffer[4]  ;
       BoundaryValue <= BoundaryValue_sum[17:5] ;
    end
end //两个周期后输出

endmodule
