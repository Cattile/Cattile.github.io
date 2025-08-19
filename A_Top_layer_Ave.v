`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/09/18 09:29:53
// Design Name: 
// Module Name: Top_layer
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


module Top_layer_Ave(
input  wire ClkChannel1,
input  wire ClkChannel2,
input  wire reset_delay_1,
input  wire reset_delay_2,
input  wire IGEDone,

input  wire FlagEn,//????
input  wire FlagFrontControl,//??????
input  wire FlagFrontResult,//??????
input  wire FlagFrontRefresh,//??????

input  wire FlagWrite,//?????
input  wire [12:0] AvgIn,//?????
 
input  wire signed [12:0] SigChannelOriginal1,
input  wire signed [12:0] SigChannelOriginal2,
output wire signed [12:0] SigChannel1,
output wire signed [12:0] SigChannelLms2,

output wire signed [12:0] AvgOut1,
output wire signed [12:0] AvgOut2,
output wire signed [12:0] LMSTimes2,

output wire FlagChannelDone1,
output wire FlagChannelDone2,

output wire FlagAveDone,
output wire FlagComDone
);
////////////////////////////////////////
DelaymoduleAve DelaymoduleChannel1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.A(SigChannelOriginal1),
.B(SigChannel1)
);
LMSCorrectionAve LMSChannel2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.sine_wave(SigChannelOriginal2),
.sine_output(SigChannelLms2),
.Correct_times(LMSTimes2)
);
///////////////////////////
AverageCalculatorAve Calculator1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.DataIn(SigChannel1),
.IGEDone(IGEDone),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.FlagChannelDone(FlagChannelDone1),
.AvgOut(AvgOut1)
);
AverageCalculatorAve Calculator2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.DataIn(SigChannelOriginal2),
.IGEDone(IGEDone),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.FlagChannelDone(FlagChannelDone2),
.AvgOut(AvgOut2)
);
 /////////////////////////±È½ÏÆ÷Ä£¿é
ComparatorAve Comparator2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.FlagCom(FlagComDone),
.A(AvgOut1),
.B(AvgOut2),
.AvgIn(AvgIn),
.FlagEn(FlagEn),
.FlagFrontContorl(FlagFrontControl),
.FlagFrontResult(FlagFrontResult),
.FlagFrontRefresh(FlagFrontRefresh),
.FlagWrite(FlagWrite),
.times(LMSTimes2),
.FlagAveDone(FlagAveDone)
);
//////////////////////////
FlagReset ChanelReset(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.FlagChannelDone1(FlagChannelDone1),
.FlagChannelDone2(FlagChannelDone2),
.FlagComDone(FlagComDone)
);
endmodule
