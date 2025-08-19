 `timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/08/29 16:27:41
// Design Name: 
// Module Name: HistogramGen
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


module HistogramGen(
input  wire clk,
input  wire reset_delay_2,
input  wire [12:0] Data,
input  wire [12:0] MaxValue,
input  wire FlagDetectDone,

output wire [12:0] bins_count_1, // 定义32个13位bin用于计数
output wire [12:0] bins_count_2,
output wire [12:0] bins_count_3,
output wire [12:0] bins_count_4,
output wire [12:0] bins_count_5,
output wire [12:0] bins_count_6,
output wire [12:0] bins_count_7,
output wire [12:0] bins_count_8,
output wire [12:0] bins_count_9,
output wire [12:0] bins_count_10,
output wire [12:0] bins_count_11,
output wire [12:0] bins_count_12,
output wire [12:0] bins_count_13,
output wire [12:0] bins_count_14,
output wire [12:0] bins_count_15,
output wire [12:0] bins_count_16,
output wire [12:0] bins_count_17,
output wire [12:0] bins_count_18,
output wire [12:0] bins_count_19,
output wire [12:0] bins_count_20,
output wire [12:0] bins_count_21,
output wire [12:0] bins_count_22,
output wire [12:0] bins_count_23,
output wire [12:0] bins_count_24,
output wire [12:0] bins_count_25,
output wire [12:0] bins_count_26,
output wire [12:0] bins_count_27,
output wire [12:0] bins_count_28,
output wire [12:0] bins_count_29,
output wire [12:0] bins_count_30,
output wire [12:0] bins_count_31,
output wire [12:0] bins_count_32,
output reg  FlagQualifier
);
      
parameter IDLE = 2'b00;
parameter HISTOGRAM = 2'b01;
parameter HISTOGRAMGEN = 2'b10;
parameter QUALIFIER = 2'b11;
reg             [2:0] state ;
reg             [2:0] next_state ;

reg  [12:0] bins [32:0];//33个13位bin用于划分区域
reg  [12:0] bins_count [31:0]; // 定义32个13位bin用于计数
reg  [11:0] count; //计数器
reg  [12:0] MaxValue_buffer;

integer i;
integer k;
parameter N = 12'd3200;//比较的数据数量
reg FlagMul; //调用乘法器标志

reg  [6:0]  count_Mul ;
wire [12:0] BoundaryValue ;
reg  [31:0] CounterStation ;

always @(posedge clk or negedge reset_delay_2 ) begin
    if (!reset_delay_2) begin
        MaxValue_buffer <= 0;
    end 
    else if (FlagDetectDone) begin 
        MaxValue_buffer <= MaxValue;
    end 
end 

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
             if (FlagDetectDone) begin 
                   next_state = HISTOGRAM;
             end else begin
                   next_state = IDLE;
             end
         end

         HISTOGRAM: begin
              if (count_Mul == 7'd35 ) begin
                    next_state = HISTOGRAMGEN;
              end else begin
                    next_state = HISTOGRAM;
              end
          end

            
          HISTOGRAMGEN:begin
            if (count==N-1) begin
                next_state = QUALIFIER;
            end else begin
                next_state = HISTOGRAMGEN;
            end
          end
                      
          QUALIFIER: begin
             next_state = IDLE;
          end

          default: begin
            next_state = IDLE;
          end 

      endcase
end
 
always @(posedge clk or negedge reset_delay_2) begin
      if (!reset_delay_2) begin
        FlagQualifier <= 0 ;
        CounterStation <= 0 ;
        count <= 0;
        FlagMul <= 0 ; //乘法器调用标志置0
        count_Mul <= 0 ;
        for (i = 0; i < 33; i = i + 1) begin
            bins[i] <= 13'd0;// 将所有寄存器初始化为0
        end
      end else begin
        case(state)
        IDLE:begin
            FlagMul <= 0 ;
            CounterStation <= 0 ;
            FlagQualifier <= 0 ;
            count <= 0 ;
            count_Mul <= 0 ;
            for (i = 0; i < 33; i = i + 1) begin
                bins[i] <= 13'd0;// 将所有寄存器初始化为0
            end
            for (i = 0; i < 32; i = i + 1) begin
                bins_count[i] <= 13'd0;// 将所有寄存器初始化为0
            end
        end 

        HISTOGRAM:begin
            FlagMul <= 1 ; // 开始调用乘法器计算直方图边界
            count_Mul <= count_Mul + 1;
            if ( count_Mul > 4 && count_Mul < 36 ) begin
                bins[count_Mul - 4] <= BoundaryValue;
            end
            bins[32] <= MaxValue_buffer ;
            end 

        HISTOGRAMGEN:begin//state == 2
            count <= count + 1;
            for (i = 0; i < 32; i = i + 1) begin
               if (Data >= bins[i] && Data < bins[i+1]) begin
                   bins_count[i] <= bins_count[i] + 1;  // 更新计数
               end else begin
                   bins_count[i] <= bins_count[i];
               end
            end
        end 

        QUALIFIER:begin
            FlagQualifier <= 1;
        end

        default:begin
            FlagMul <= 0 ;
            FlagQualifier <= 0 ;
            count <= 0 ;
            count_Mul <= 0 ;
        end 
        endcase
      end 
end

Multiplier_Histogram Multiplier_Histogram_1(
.clk(clk),
.reset_delay_2(reset_delay_2),
.MaxValue(MaxValue_buffer),
.FlagMul(FlagMul),
.BoundaryValue(BoundaryValue)
);



assign bins_count_1  = bins_count[0];
assign bins_count_2  = bins_count[1];
assign bins_count_3  = bins_count[2];
assign bins_count_4  = bins_count[3];
assign bins_count_5  = bins_count[4];
assign bins_count_6  = bins_count[5];
assign bins_count_7  = bins_count[6];
assign bins_count_8  = bins_count[7];
assign bins_count_9  = bins_count[8];
assign bins_count_10 = bins_count[9];
assign bins_count_11 = bins_count[10];
assign bins_count_12 = bins_count[11];
assign bins_count_13 = bins_count[12];
assign bins_count_14 = bins_count[13];
assign bins_count_15 = bins_count[14];
assign bins_count_16 = bins_count[15];
assign bins_count_17 = bins_count[16];
assign bins_count_18 = bins_count[17];
assign bins_count_19 = bins_count[18];
assign bins_count_20 = bins_count[19];
assign bins_count_21 = bins_count[20];
assign bins_count_22 = bins_count[21];
assign bins_count_23 = bins_count[22];
assign bins_count_24 = bins_count[23];
assign bins_count_25 = bins_count[24];
assign bins_count_26 = bins_count[25];
assign bins_count_27 = bins_count[26];
assign bins_count_28 = bins_count[27];
assign bins_count_29 = bins_count[28];
assign bins_count_30 = bins_count[29];
assign bins_count_31 = bins_count[30];
assign bins_count_32 = bins_count[31];

endmodule
