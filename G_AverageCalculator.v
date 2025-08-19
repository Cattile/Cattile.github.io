`timescale 1ns / 1ps
module AverageCalculator (
    input  wire clk,                // 时钟信号
    input  wire reset_delay_2,              // 复位信号
    input  wire signed [12:0] data_in,  // 输入的12位带符号数据
    input  wire PassQuality,
    input  wire FlagEn,
    input  wire FlagFrontResult,
    input  wire FlagComparatorToAve,

    output reg  flag_chanel_done,        //数据收集完毕的标志
    output reg  [17:0] avg_out   // 计算得到的平均值
);
    // 参数定义
    parameter DATAWIDTH  = 15;
    parameter N          = 2**DATAWIDTH;           // 每批次数据的数量2^16 

    // 内部信号和寄存器
    reg        [12+DATAWIDTH:0] sum;         // 数据和寄存器，用于累加数据
    reg        [DATAWIDTH:0]    count;       // 数据计数器，计数当前已接收的数据数量
 
    // 状态机状态定义
    parameter            IDLE     = 2'b01;
    parameter            COLLECT  = 2'b10;      
    parameter            CALC_AVG = 2'b11;    
    reg [2:0]            state ;
    reg [2:0]            next_state ;
    wire  FlagOut;     

    reg   PassQuality_delay;

    assign FlagOut = FlagEn || FlagFrontResult ; 
    assign FlagCal = PassQuality || FlagComparatorToAve;

    // 状态机的下一个状态逻辑
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // 状态机的状态转移逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                if (FlagCal && !FlagOut) begin 
                    next_state = COLLECT;
                end else begin
                    next_state = IDLE;
                end
            end
            
            COLLECT: begin
                if (count == N -1) begin
                    next_state = CALC_AVG;
                end else begin
                    next_state = COLLECT;
                end
            end
                          
            CALC_AVG: begin
                next_state = IDLE;
            end
            
            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // 数据收集和累加
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            sum <= 0;
        end else if (state == IDLE || state == CALC_AVG) begin
            sum <= 0;
        end else if (state == COLLECT) begin
            sum <= sum + data_in;
        end else begin
            sum <= sum;
        end
    end
    
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            count <= 0;
        end else if (state == IDLE || state == CALC_AVG) begin
            count <= 0;
        end else if (state == COLLECT) begin
            count <= count + 1;
        end else begin
            count <= count;
        end
    end
    
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            avg_out <= 0;
        end else if (state == IDLE) begin
            avg_out <= avg_out;
        end else if (state == CALC_AVG) begin
            avg_out <= (sum + 2**(DATAWIDTH - 5)) >>> (DATAWIDTH - 5);
        end else begin
            avg_out <= avg_out;
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            flag_chanel_done <= 0;
        end else if (state == IDLE) begin
            flag_chanel_done <= 0;
        end else if (state == CALC_AVG) begin
            flag_chanel_done <= 1;
        end else begin
            flag_chanel_done <= flag_chanel_done;
        end
    end

endmodule
