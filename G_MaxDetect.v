`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/08/29 11:12:41
// Design Name: 
// Module Name: MaxDetect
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


module MaxDetect(
input  wire clk,
input  wire reset_delay_2,
input  wire FlagEn,
input  wire FlagFrontResult,
input  wire FlagAveDone,       ////失调失配已校正
input  wire ReCal_badsig,     /////从Qualifier返回，表示信号范围错误
input  wire ReCal_newupdate,    /////从Com返回，表示已完成一次校正
input  wire [12:0] Data,
output reg  [12:0] MaxValue,
output reg  FlagDetectDone     ////最大值检测已完成
);  
      
    reg             [11:0] count; 
    parameter       N           = 2**12; 
    parameter       IDLE        = 2'b00;
    parameter       DETECT      = 2'b01;
    parameter       DETECTDONE  = 2'b10;  
    reg             [1:0] state ;
    reg             [1:0] next_state ;
    reg             Flag_lowValue;
    always @(posedge clk or negedge reset_delay_2  ) begin
        if (!reset_delay_2) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            Flag_lowValue <= 1;
        end 
        else if (state == DETECTDONE) begin 
            if (MaxValue < 400) begin 
                Flag_lowValue <= 1;
            end 
            else begin 
                Flag_lowValue <= 0;
            end 
        end 
        else begin 
            Flag_lowValue <= Flag_lowValue;
        end 
    end 

    assign Flag_out = FlagEn || FlagFrontResult;
    assign Flag_in  = Flag_lowValue || ReCal_badsig || ReCal_newupdate;

    always @(*) begin
        case (state)
            IDLE: begin
                if (Flag_in && (FlagAveDone && !Flag_out)) begin 
                    next_state = DETECT;
                end else begin
                    next_state = IDLE;
                end
            end

            DETECT: begin
                if (count == N -1) begin
                    next_state = DETECTDONE;
                end else begin
                    next_state = DETECT;
                end
            end
            
            DETECTDONE: begin
                next_state = IDLE;
            end
      
            default: begin
                next_state = IDLE;
            end
        endcase
    end
    
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            count <= 0;
        end else begin
            case (state)
                IDLE:    count <= 0;
                DETECT:  count <= count + 1;
                default: count <= count;
            endcase
        end
    end   
    
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagDetectDone <= 0;
        end else begin
            case (state)
                IDLE:         FlagDetectDone <= 0;
                DETECTDONE:   if (MaxValue > 400) begin 
                                   FlagDetectDone <= 1;
                              end else begin 
                                   FlagDetectDone <= 0;
                              end
                default:      FlagDetectDone <= FlagDetectDone;
            endcase
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            MaxValue <= 0;
        end else begin
            case (state)
                IDLE:    MaxValue <= 0;
                DETECT: begin
                    if (Data > MaxValue)
                        MaxValue <= Data;
                    else
                        MaxValue <= MaxValue;
                end
                default: MaxValue <= MaxValue;
            endcase
        end
    end
endmodule
