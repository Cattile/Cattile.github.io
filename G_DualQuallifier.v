`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/03 15:51:23
// Design Name: 
// Module Name: DualQuallifier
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


module DualQuallifier(
    input  wire clk,
    input  wire reset_delay_2,

    input  wire PassQualifyPre,
    input  wire FailQualifyPre,
    input  wire [6:0] ComThre,

    input  wire QualifyDoneChannel1,
    input  wire QualifyDoneChannel2,
    
    input  wire [13:0] DistanceSum1,
    input  wire [13:0] DistanceSum2,

    output reg  PassQualify,
    output reg  FailQualify
    );

    reg [13:0] DistanceSumBuffer1;
    reg [13:0] DistanceSumBuffer2;
    reg [13:0] DistanceDIF;

    reg PassQualifyPreBuffer;
    reg FailQualifyPreBuffer;

    reg FlagFailQualify;

    reg PassQualifyBuffer;
    reg FailQualifyBuffer;

    reg  [1:0] state;
    reg  [1:0] next_state;
    parameter IDLE =2'b00;
    parameter QUADIFF  =2'b01;

    always @(posedge clk or negedge reset_delay_2) begin 
        if (!reset_delay_2) begin 
            state <= IDLE;
        end else begin 
            state <= next_state;
        end 
    end 

    always @(*) begin 
        case(state)
        IDLE:begin 
            if (QualifyDoneChannel1 || QualifyDoneChannel2)begin 
                next_state <= QUADIFF;
            end else begin 
                next_state <= IDLE;
            end 
        end 

        QUADIFF:begin 
            next_state <= IDLE;
        end 

        default:begin 
            next_state <= IDLE;
        end 
        endcase
    end 

    always @(posedge clk or negedge reset_delay_2)begin
        if (!reset_delay_2) begin 
            DistanceSumBuffer1 <= 0;
            DistanceSumBuffer2 <= 0;
            PassQualifyPreBuffer <= 0;
            FailQualifyPreBuffer <= 0;
        end else if (state == IDLE )begin 
            DistanceSumBuffer1 <= DistanceSum1;
            DistanceSumBuffer2 <= DistanceSum2;
            PassQualifyPreBuffer <= PassQualifyPre;
            FailQualifyPreBuffer <= FailQualifyPre;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin 
        if(!reset_delay_2) begin 
            DistanceDIF <= 0;
        end else if (state == IDLE) begin
            if (DistanceSumBuffer2 > DistanceSumBuffer1) begin 
                DistanceDIF <= DistanceSumBuffer2 - DistanceSumBuffer1;
            end else begin 
                DistanceDIF <= DistanceSumBuffer1 - DistanceSumBuffer2;
            end 
        end else begin 
            DistanceDIF <= DistanceDIF;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin 
        if (!reset_delay_2) begin 
            PassQualifyBuffer <= 0;
            FailQualifyBuffer <= 0;
        end else begin 
            case(state)
            IDLE:begin 
                PassQualifyBuffer <= 0;
                FailQualifyBuffer <= 0;
            end 

            QUADIFF:begin 
                if (FailQualifyPreBuffer || DistanceDIF > ComThre)begin 
                    FailQualifyBuffer <= 1;
                end else begin 
                    PassQualifyBuffer <= 1;
                end 
            end 
            
            default: begin 
                FailQualifyBuffer <= FailQualifyBuffer;
                PassQualifyBuffer <= PassQualifyBuffer;
            end 
            endcase
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            PassQualify <= 0;
        end 
        else begin 
            PassQualify <= PassQualifyBuffer;
        end 
    end 

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            FailQualify <= 0;
        end 
        else begin 
            FailQualify <= FailQualifyBuffer;
        end 
    end 
endmodule
