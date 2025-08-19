`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/08/29 20:35:47
// Design Name: 
// Module Name: Qualifier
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


module Qualifier(
input  wire clk,
input  wire reset_delay_2,
input  wire FlagQualifier, //检测开始标志

input  wire [12:0] MaxValue,
input  wire [12:0] bins_count_1,
input  wire [12:0] bins_count_2,
input  wire [12:0] bins_count_3,
input  wire [12:0] bins_count_4,
input  wire [12:0] bins_count_5,
input  wire [12:0] bins_count_6,
input  wire [12:0] bins_count_7,
input  wire [12:0] bins_count_8,
input  wire [12:0] bins_count_9,
input  wire [12:0] bins_count_10,
input  wire [12:0] bins_count_11,
input  wire [12:0] bins_count_12,
input  wire [12:0] bins_count_13,
input  wire [12:0] bins_count_14,
input  wire [12:0] bins_count_15,
input  wire [12:0] bins_count_16,
input  wire [12:0] bins_count_17,
input  wire [12:0] bins_count_18,
input  wire [12:0] bins_count_19,
input  wire [12:0] bins_count_20,
input  wire [12:0] bins_count_21,
input  wire [12:0] bins_count_22,
input  wire [12:0] bins_count_23,
input  wire [12:0] bins_count_24,
input  wire [12:0] bins_count_25,
input  wire [12:0] bins_count_26,
input  wire [12:0] bins_count_27,
input  wire [12:0] bins_count_28,
input  wire [12:0] bins_count_29,
input  wire [12:0] bins_count_30,
input  wire [12:0] bins_count_31,
input  wire [12:0] bins_count_32,

input  wire [13:0] HIStogramThre,

output reg FlagQualifyDone,
output reg PassQualify,
output reg FailQualify, 

output reg [13:0] Distance_Sum
    );


reg             [1:0]  state ;
reg             [1:0]  next_state ;      
parameter IDLE = 2'b00;
parameter QUALIFY = 2'b01;
parameter QUALIFYDONE = 2'b10;

integer i ;  // 用于循环的变量
reg             [5:0] count_Times ;
parameter average_Value = 13'd100 ;   // 创建一个数组来存放所有的输入

reg [12:0] bins_count_array [31:0] ;  // 创建一个数组来存放所有的输入

reg [13:0] Distance ;
reg [4:0]  count_Empty ; 
reg [2:0]  count_High ;
reg [2:0]  count_Low ;
reg QualifyDone;

reg   FailQualifyEmpty  ;
reg   FailQualifyHigh  ;
reg   FailQualifyLow  ;
reg   FailQualifyDistance  ;

always @(posedge clk or negedge reset_delay_2 ) begin
     if (!reset_delay_2) begin
         state <= IDLE;
     end else begin
         state <= next_state;
     end
end

always @(*) begin
        case (state)
        IDLE: begin
             if (FlagQualifier) begin 
                   next_state = QUALIFY;
             end else begin
                   next_state = IDLE;
             end
         end

         QUALIFY: begin
              if (QualifyDone) begin
                    next_state = QUALIFYDONE;
              end else begin
                    next_state = QUALIFY;
              end
          end
          
         QUALIFYDONE: begin
              next_state = IDLE;
          end
                  
          default: begin
              next_state = IDLE;
          end
      endcase
end

always @(posedge clk or negedge reset_delay_2) begin 
    if (!reset_delay_2) begin 
        for (i = 0;i < 32 ;i = i + 1) begin 
            bins_count_array[i] <= 0;
        end 
    end else if (FlagQualifier) begin
            bins_count_array[0]  <= bins_count_1;
            bins_count_array[1]  <= bins_count_2;
            bins_count_array[2]  <= bins_count_3;
            bins_count_array[3]  <= bins_count_4;
            bins_count_array[4]  <= bins_count_5;
            bins_count_array[5]  <= bins_count_6;
            bins_count_array[6]  <= bins_count_7;
            bins_count_array[7]  <= bins_count_8;
            bins_count_array[8]  <= bins_count_9;
            bins_count_array[9]  <= bins_count_10;
            bins_count_array[10] <= bins_count_11;
            bins_count_array[11] <= bins_count_12;
            bins_count_array[12] <= bins_count_13;
            bins_count_array[13] <= bins_count_14;
            bins_count_array[14] <= bins_count_15;
            bins_count_array[15] <= bins_count_16;
            bins_count_array[16] <= bins_count_17;
            bins_count_array[17] <= bins_count_18;
            bins_count_array[18] <= bins_count_19;
            bins_count_array[19] <= bins_count_20;
            bins_count_array[20] <= bins_count_21;
            bins_count_array[21] <= bins_count_22;
            bins_count_array[22] <= bins_count_23;
            bins_count_array[23] <= bins_count_24;
            bins_count_array[24] <= bins_count_25;
            bins_count_array[25] <= bins_count_26;
            bins_count_array[26] <= bins_count_27;
            bins_count_array[27] <= bins_count_28;
            bins_count_array[28] <= bins_count_29;
            bins_count_array[29] <= bins_count_30;
            bins_count_array[30] <= bins_count_31;
            bins_count_array[31] <= bins_count_32;
        end 
end 

always @(posedge clk or negedge reset_delay_2) begin
      if (!reset_delay_2) begin
          Distance_Sum <= 0;
          Distance <= 0;
          count_Low  <= 0 ;
          count_High <= 0 ;
          count_Empty <= 0 ;
        
          FailQualifyEmpty <= 0 ;
          FailQualifyHigh <= 0 ;
          FailQualifyLow <= 0 ;
          FailQualifyDistance <= 0 ;
          
          QualifyDone <= 0;
          count_Times <= 0;

          FlagQualifyDone <= 0;

      end else begin
        case(state)
        IDLE:begin
          Distance_Sum <= 0;
          Distance <= 0;
          count_Low  <= 0 ;
          count_High <= 0 ;
          count_Empty <= 0 ;
          
          PassQualify <= 0 ;
          FailQualify <= 0 ;
          
          FailQualifyEmpty <= 0 ;
          FailQualifyHigh <= 0 ;
          FailQualifyLow <= 0 ;
          FailQualifyDistance <= 0 ;
          
          QualifyDone <= 0;
          count_Times <= 0;

          FlagQualifyDone <= 0;
        end 

        QUALIFY:begin      
          count_Times <= count_Times + 1;
          if ( count_Times == 33 ) begin
                QualifyDone <= 1;
          end 
          if ( count_Times == 32 ) begin
                Distance_Sum <= Distance_Sum + Distance;
          end 
          if (31 >= count_Times ) begin
              if ( bins_count_array[count_Times] == 0) begin 
                  count_Empty <= count_Empty + 1;
              end
 ////////////////////////////////////////////////////////////         
              if ( count_Times > 27 ) begin 
                  if ( bins_count_array[count_Times] == 0) begin 
                     count_High <= count_High + 1;
                  end
              end
///////////////////////////////////////////////////////////   
              if ( 4 > count_Times) begin 
                   if ( bins_count_array[count_Times] == 0) begin 
                     count_Low <= count_Low + 1;
                   end
              end
///////////////////////////////////////////////////////////   
              if (bins_count_array[count_Times] >= average_Value) begin
                    Distance_Sum <= Distance_Sum + Distance;
                    Distance <= bins_count_array[count_Times] - average_Value;
              end 
              else begin
                    Distance_Sum <= Distance_Sum + Distance;
                    Distance <= average_Value - bins_count_array[count_Times];
              end
          end
          if ( Distance_Sum >= HIStogramThre ) begin
              FailQualifyDistance <= 1;
          end // 距离检测
          if ( count_High > 2 ) begin
              FailQualifyHigh <= 1;
          end // High空置Bins数量检测
          if ( count_Low > 2 ) begin
              FailQualifyLow <= 1;
          end // Low空置Bins数量检测
          if ( count_Empty == 16 ) begin
              FailQualifyEmpty <= 1;
          end // 空置Bins数量检测
///////////////////////////////////////////////////////////   
        end 
        
        QUALIFYDONE:begin
            FlagQualifyDone <= 1;
          if ( FailQualifyDistance || FailQualifyLow || FailQualifyHigh || FailQualifyEmpty) begin
            FailQualify <= 1;
          end else begin
            PassQualify <= 1;        
          end
        end 

        default:begin
          Distance_Sum <= 0;
          Distance <= 0;
          count_Low  <= 0 ;
          count_High <= 0 ;
          count_Empty <= 0 ;
          
          PassQualify <= 0 ;
          FailQualify <= 0 ;
          
          FailQualifyEmpty <= 0 ;
          FailQualifyHigh <= 0 ;
          FailQualifyLow <= 0 ;
          FailQualifyDistance <= 0 ;
          
          QualifyDone <= 0;
          count_Times <= 0;
        end 
        endcase
      end 
 end
 
          
endmodule
