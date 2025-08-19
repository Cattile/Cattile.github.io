`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/06/24 10:49:30
// Design Name: 
// Module Name: comparator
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


module Comparator (
    input  wire clk,
    input  wire FlagChanelDone_1,
    input  wire FlagChanelDone_2,
    input  wire reset_delay_2,
    input  wire [17:0] A,
    input  wire [17:0] B,

    input  wire FlagEn,
    input  wire FlagFrontControl,
    input  wire FlagFrontResult,
    input  wire FlagWrite,
    input  wire FlagFrontRefresh,
    input  wire signed [7:0] TimesIn,

    output reg FlagComparatorToAve,
    output reg FlagComparatorToQua,
    output reg signed [7:0] times,

    output wire FlagCalDone,
    output reg  FlagGainDone
);

    wire FlagCom = FlagChanelDone_1||FlagChanelDone_2;
    wire FlagOut = FlagEn || FlagFrontResult;

    reg FlagComDelay1;
    reg FlagComDelay2;
    reg FlagComDelay3;

    reg FlagComPulse;
    reg FlagComPulse1;

    reg [2:0] counter;
    reg FlagGainDoneBuffer;
    reg FlagFrontControlBuffer;
    
    
    reg    [7:0] times_front;
    
    assign FlagCalDone = FlagGainDone;

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComDelay1 <= 0;
        end else begin
            FlagComDelay1 <= FlagCom;
        end
    end//组装数据
 
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComPulse <= 0;
        end 
        else if (!FlagCom && FlagComDelay1) begin
            FlagComPulse <= 1;
        end 
        else begin 
            FlagComPulse <= 0;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComPulse1 <= 0;
        end 
        else begin
            FlagComPulse1 <= FlagComPulse;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin 
        if (!reset_delay_2) begin 
            FlagComDelay2 <= 0;
        end 
        else begin 
            FlagComDelay2 <= FlagComPulse1;
        end 
    end //开始比较

    always @(posedge clk or negedge reset_delay_2) begin 
        if (!reset_delay_2) begin 
            FlagComDelay3 <= 0;
        end 
        else begin 
            FlagComDelay3 <= FlagComDelay2;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagFrontControlBuffer <= 0;
        end 
        else begin 
            FlagFrontControlBuffer <= FlagFrontControl;
        end 
    end 

    reg  [17:0] A_upper;
    reg  [17:0] A_upper_1;
    reg  [17:0] A_upper_2;
    reg  [17:0] A_lower;

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            A_upper_1 <= 0;
        end 
        else if (FlagComPulse) begin 
            A_upper_1 <= A ;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            A_upper_2 <= 0;
        end 
        else if (FlagComPulse) begin 
            A_upper_2 <= A >>> 12;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            A_upper <= 0;
        end 
        else if (FlagComPulse1) begin 
            A_upper <= A_upper_1 + A_upper_2;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            A_lower <= 0;
        end 
        else if (FlagComPulse1) begin 
            A_lower <= A_upper_1 - A_upper_2;
        end 
    end
    

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            times <= 0;
        end 
        else if (FlagEn) begin 
            times <= 0;
        end 
        else if (FlagFrontResult) begin 
            times <= times_front;
        end 
        else if (FlagWrite) begin 
            times <= TimesIn;
        end 
        else if (FlagComDelay2 && !FlagGainDone) begin //前台校准
            if (B > A_upper) begin
                times <= times - 2;
            end 
            else if (B < A_lower) begin
                times <= times + 2;
            end 
            else begin 
                times <= times;
            end
        end 
        else if (FlagComDelay2 && FlagGainDone) begin 
            if (B > A_upper) begin
                times <= times - 1;
            end 
            else if (B < A_lower) begin
                times <= times + 1;
            end 
            else begin 
                times <= times;
            end
        end 
        else begin 
            times <= times;
        end
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            times_front <= 0;
        end 
        else if (FlagFrontControl && !FlagFrontControlBuffer) begin
            times_front <= times;
        end  
        else if (FlagComDelay3 && (counter == 4) && !FlagGainDoneBuffer) begin 
            times_front <= times;
        end 
        else begin 
            times_front <= times_front;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            counter <= 0;
        end 
        else if (FlagComDelay2 && !FlagGainDone) begin
            if (B < A_upper && B > A_lower ) begin 
                counter <= counter + 1;
            end 
            else begin 
                counter <= 0;
            end 
        end
        else begin 
            counter <= counter;
        end 
    end 
    
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagGainDone <= 0;
        end 
        else if (counter == 4) begin 
            FlagGainDone <= 1;
        end 
        else if (FlagFrontControl) begin 
            FlagGainDone <= 1;
        end 
        else begin 
            FlagGainDone <= FlagGainDone;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagGainDoneBuffer <= 0;
        end 
        else if (FlagComDelay3 && (counter == 4)) begin 
            FlagGainDoneBuffer <= 1;
        end 
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComparatorToAve <= 0;
        end 
        else begin 
            case(FlagGainDone)
                1: begin //已完成前台校准
                    if (FlagComDelay2 && (B > A_lower && B < A_upper)) begin 
                        FlagComparatorToAve <= 0;
                    end 
                    else if (FlagComDelay2 && (B < A_lower || B > A_upper))begin 
                        FlagComparatorToAve <= 1;
                    end 
                    else begin 
                        FlagComparatorToAve <= 0; 
                    end 
                end 

                0: begin 
                    if (FlagComDelay2) begin 
                        FlagComparatorToAve <= 1;
                    end 
                    else begin 
                        FlagComparatorToAve <= 0;
                    end 
                end 

                default: FlagComparatorToAve <= FlagComparatorToAve;
            endcase
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComparatorToQua <= 0;
        end 
        else begin 
            case(FlagGainDone)
                1: begin //已完成前台校准
                    if (FlagComDelay2 && (B > A_lower && B < A_upper)) begin 
                        FlagComparatorToQua <= 1;
                    end 
                    else begin 
                        FlagComparatorToQua <= 0;
                    end 
                end 

                0: begin 
                    if (FlagComDelay3 && counter == 4) begin 
                        FlagComparatorToQua <= 1;
                    end 
                    else begin 
                        FlagComparatorToQua <= 0;
                    end 
                end 

                default: FlagComparatorToQua <= FlagComparatorToQua;
            endcase
        end 
    end 

endmodule
