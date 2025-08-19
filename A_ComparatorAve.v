`timescale 1ns / 1ps

module ComparatorAve (
    input  wire clk,
    input  wire FlagCom,
    input  wire reset_delay_2,
    input  wire signed [12:0] A,
    input  wire signed [12:0] B,
    input  wire signed [12:0] AvgIn,

    input  wire FlagEn,//使能端
    input  wire FlagFrontResult,//使用前台结果
    input  wire FlagFrontContorl,//强制记录一个前台值
    input  wire FlagFrontRefresh,//后台结果刷给前台
    input  wire FlagWrite,

    output reg  signed [12:0] times,
    output reg  FlagAveDone
);
    reg FlagComDelay; 


    reg signed [12:0] times_front;
    reg signed [12:0] A_buffer;

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagComDelay <= 0;
        end 
        else begin 
            FlagComDelay <= FlagCom;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            A_buffer <= 0;
        end 
        else begin 
            A_buffer <= A;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            times_front <= 0;
        end 
        else if (FlagComDelay && FlagFrontRefresh) begin
            times_front <= times;
        end 
        else if (FlagComDelay && FlagFrontContorl) begin  
            times_front <= times_front;
        end 
        else if (FlagComDelay && FlagAveDone) begin 
            times_front <= times_front;
        end 
        else if (FlagComDelay && !FlagAveDone) begin 
            times_front <= A_buffer - B;
        end 
        else begin 
            times_front <= times_front;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FlagAveDone <= 0;
        end 
        else if (FlagCom) begin 
            if (times_front == A_buffer - B) begin 
                FlagAveDone <= 1;
            end 
            else begin 
                FlagAveDone <= FlagAveDone;
            end 
        end 
        else begin 
            FlagAveDone <= FlagAveDone;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            times <= 0;
        end 
        else if (FlagCom) begin
            if (FlagEn) begin 
                times <= 0;
            end 
            else if (FlagFrontResult) begin
                times <= times_front;
            end 
            else if (FlagWrite) begin 
                times <= AvgIn;
            end 
            else begin 
                times <= A_buffer - B;
            end 
        end 
        else begin 
            times <= times;
        end 
    end 
            




endmodule