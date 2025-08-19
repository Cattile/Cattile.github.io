`timescale 1ns / 1ps
module AverageCalculatorAve (
    input  wire clk,                   //时钟信号
    input  wire reset_delay_2,                 //复位信号
    input  wire signed [12:0] DataIn,  //输入的12位带符号数据
    input  wire IGEDone,

    input  wire FlagEn,
    input  wire FlagFrontResult,

    output reg  FlagChannelDone,       //数据收集完毕的标志
    output reg  signed [12:0] AvgOut   //计算得到的平均值
);

    parameter DataWidth  = 15; 
    parameter N          = 2**DataWidth;  
           

    reg signed [12+DataWidth:0] sum;         // 数据和寄存器，用于累加数据
    reg        [DataWidth:0]    count;       // 数据计数器，计数当前已接收的数据数量

    // 状态机状态定义
    parameter            IDLE              = 2'b00;
    parameter            COLLECT           = 2'b01;
    parameter            CALCAVG           = 2'b11;            
    reg [2:0]            state ;
    reg [2:0]            next_state ;
    // 状态机的下一个状态逻辑
    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    
    assign FlagOut =  FlagEn || FlagFrontResult;

    // 状态机的状态转移逻辑
    always @(*) begin
        case (state)
            IDLE: begin
                if (IGEDone && !FlagOut ) begin 
                    next_state = COLLECT;
                end 
                else begin 
                    next_state = IDLE;
                end
            end

            COLLECT: begin
                if (count == N) begin
                    next_state = CALCAVG;
                end else begin
                    next_state = COLLECT;
                end
            end

            CALCAVG: begin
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
            count <= 0;
        end else begin
            case (state)
                COLLECT: begin
                    count <= count + 1;
                end
                CALCAVG: begin
                    count <= 0;
                end
                default: begin
                    count <= count;
                end
            endcase
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            sum <= 0;
        end else begin
            case (state)
                COLLECT: begin
                    sum <= sum + DataIn;
                end
                CALCAVG: begin
                    sum <= 0;
                end
                default: begin
                    sum <= sum;
                end
            endcase
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if (!reset_delay_2) begin
            AvgOut <= 0;
        end else begin
            case (state)
                CALCAVG: begin
                    AvgOut <= (sum + 2**(DataWidth - 1)) >>> DataWidth;
                end
                default: begin
                    AvgOut <= AvgOut;
                end
            endcase
        end
    end

    always @(posedge clk or negedge reset_delay_2) begin
        if(!reset_delay_2) begin
            FlagChannelDone <= 0;
        end 
        else begin 
            case (state)
                CALCAVG:FlagChannelDone <= 1;
                default:FlagChannelDone <= 0;
            endcase
        end 
    end 
                


endmodule
