`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/03 10:51:55
// Design Name: 
// Module Name: Top_layer_Histogram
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


module Top_layer_Gain(
input  wire ClkChannel1,
input  wire ClkChannel2,
input  wire reset_delay_1,
input  wire reset_delay_2,

input  wire [13:0] HIStogramThre,
input  wire [6:0]  ComThre,

input  wire FlagEn,//ʹ���ź�
input  wire FlagFrontControl,//ǿ���˳�ǰ̨
input  wire FlagFrontResult,//ʹ��ǰ̨���?
input  wire FlagFrontRefresh,//ˢ��ǰ̨���?
input  wire FlagWrite,//д��У׼ֵ
input  wire signed [7:0] TimesIn,
input  wire FlagAveDone,

input  wire signed [12:0] SigChannelOriginal1,
input  wire signed [12:0] SigChannelOriginal2,

output wire PassQualify,
output wire FlagCalDone,
output wire FlagGainDone,

output wire signed [17:0] AvgOut1,
output wire signed [17:0] AvgOut2,
output wire signed [7:0]  LmsTimes,

output wire [13:0] DistanceSum1,
output wire [13:0] DistanceSum2,

output wire signed [12:0] SigChannel1_1,
output wire signed [12:0] SigChannel1_2,
output wire signed [12:0] SigChannel2_1,
output wire signed [12:0] SigChannel2_2
    );
wire  [12:0] bins_count_1;
wire  [12:0] bins_count_2;
wire  [12:0] bins_count_3;
wire  [12:0] bins_count_4;
wire  [12:0] bins_count_5;
wire  [12:0] bins_count_6;
wire  [12:0] bins_count_7;
wire  [12:0] bins_count_8;
wire  [12:0] bins_count_9;
wire  [12:0] bins_count_10;
wire  [12:0] bins_count_11;
wire  [12:0] bins_count_12;
wire  [12:0] bins_count_13;
wire  [12:0] bins_count_14;
wire  [12:0] bins_count_15;
wire  [12:0] bins_count_16;
wire  [12:0] bins_count_17;
wire  [12:0] bins_count_18;
wire  [12:0] bins_count_19;
wire  [12:0] bins_count_20;
wire  [12:0] bins_count_21;
wire  [12:0] bins_count_22;
wire  [12:0] bins_count_23;
wire  [12:0] bins_count_24;
wire  [12:0] bins_count_25;
wire  [12:0] bins_count_26;
wire  [12:0] bins_count_27;
wire  [12:0] bins_count_28;
wire  [12:0] bins_count_29;
wire  [12:0] bins_count_30;
wire  [12:0] bins_count_31;
wire  [12:0] bins_count_32;

wire  [12:0] bins_count2_1;
wire  [12:0] bins_count2_2;
wire  [12:0] bins_count2_3;
wire  [12:0] bins_count2_4;
wire  [12:0] bins_count2_5;
wire  [12:0] bins_count2_6;
wire  [12:0] bins_count2_7;
wire  [12:0] bins_count2_8;
wire  [12:0] bins_count2_9;
wire  [12:0] bins_count2_10;
wire  [12:0] bins_count2_11;
wire  [12:0] bins_count2_12;
wire  [12:0] bins_count2_13;
wire  [12:0] bins_count2_14;
wire  [12:0] bins_count2_15;
wire  [12:0] bins_count2_16;
wire  [12:0] bins_count2_17;
wire  [12:0] bins_count2_18;
wire  [12:0] bins_count2_19;
wire  [12:0] bins_count2_20;
wire  [12:0] bins_count2_21;
wire  [12:0] bins_count2_22;
wire  [12:0] bins_count2_23;
wire  [12:0] bins_count2_24;
wire  [12:0] bins_count2_25;
wire  [12:0] bins_count2_26;
wire  [12:0] bins_count2_27;
wire  [12:0] bins_count2_28;
wire  [12:0] bins_count2_29;
wire  [12:0] bins_count2_30;
wire  [12:0] bins_count2_31;
wire  [12:0] bins_count2_32;
    
wire signed [12:0] SigChannelDelay1;
wire signed [12:0] SigChannelDelay2;

wire signed [12:0] AbsSigChannelOriginal1;

wire signed [12:0] AbsSigChannel2;


wire [12:0] MaxValue1;
wire FlagDetectDone1;
wire FlagQualifier1;

wire QualifyDone1;
wire QualifyDone2;

wire [12:0] MaxValue2;
wire FlagDetectDone2;
wire FlagQualifier2;

wire PassQualifyPre;
wire FailQualifyPre;

wire FailQualify;

wire PassQualify1;
wire PassQualify2;

wire FailQualify1;
wire FailQualify2;

wire FlagChanelDone1;
wire FlagChanelDone2;

wire FlagComparatorToAve;
wire ReCal_newupdate;    /////��AveCal���أ���ʾ�����һ��У��?

//////////////////////////////////////
Delay_module_Input Delay_module_Input_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.SineInput(SigChannelOriginal1),
.SineOutput(SigChannelDelay1)
);

Delay_module_Input Delay_module_Input_2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.SineInput(SigChannelOriginal2),
.SineOutput(SigChannelDelay2)
);
////////////////////////////////////
Delaymodule Delaymodule_Channel_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.A(SigChannelDelay1),
.B_1(SigChannel1_1),
.B_2(SigChannel1_2)
);
LMS_correction  LMS_correction_2channels(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.sine_wave(SigChannelDelay2),
.Correct_times_gain(LmsTimes),
.sine_output_1(SigChannel2_1),
.sine_output_2(SigChannel2_2)
);
////////////////////////////////////
Abs_Value Abs_Value_1(
.reset_delay_2(reset_delay_1),
.clk(ClkChannel1),
.data_in(SigChannel1_2),
.abs_out(AbsSigChannelOriginal1)
);
Abs_Value Abs_Value_2(
.reset_delay_2(reset_delay_2),
.clk(ClkChannel2),
.data_in(SigChannel2_2),
.abs_out(AbsSigChannel2)
);
////////////////////////////
MaxDetect MaxDetect_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.FlagAveDone(FlagAveDone), ////ʧ��ʧ����У��
.ReCal_badsig(FailQualify), /////��Qualifier���أ���ʾ�ź�Ϊ��ɲ���?
.ReCal_newupdate(ReCal_newupdate),/////��AveCal���أ���ʾ�����һ��У��?
.Data(AbsSigChannelOriginal1),
.MaxValue(MaxValue1),
.FlagDetectDone(FlagDetectDone1)   ////���ֵ��������?
);
HistogramGen HistogramGen_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.Data(AbsSigChannelOriginal1),
.MaxValue(MaxValue1),
.FlagDetectDone(FlagDetectDone1), ////���ֵ�����ɣ���ʼ����ֱ���?    
.FlagQualifier(FlagQualifier1),    ////��ʼ��ֱ��ͼ������

.bins_count_1(bins_count_1),
.bins_count_2(bins_count_2),
.bins_count_3(bins_count_3),
.bins_count_4(bins_count_4),
.bins_count_5(bins_count_5),
.bins_count_6(bins_count_6),
.bins_count_7(bins_count_7),
.bins_count_8(bins_count_8),
.bins_count_9(bins_count_9),
.bins_count_10(bins_count_10),
.bins_count_11(bins_count_11),
.bins_count_12(bins_count_12),
.bins_count_13(bins_count_13),
.bins_count_14(bins_count_14),
.bins_count_15(bins_count_15),
.bins_count_16(bins_count_16),
.bins_count_17(bins_count_17),
.bins_count_18(bins_count_18),
.bins_count_19(bins_count_19),
.bins_count_20(bins_count_20),
.bins_count_21(bins_count_21),
.bins_count_22(bins_count_22),
.bins_count_23(bins_count_23),
.bins_count_24(bins_count_24),
.bins_count_25(bins_count_25),
.bins_count_26(bins_count_26),
.bins_count_27(bins_count_27),
.bins_count_28(bins_count_28),
.bins_count_29(bins_count_29),
.bins_count_30(bins_count_30),
.bins_count_31(bins_count_31),
.bins_count_32(bins_count_32)
);
Qualifier Qualifier_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.MaxValue(MaxValue1),
.FlagQualifier(FlagQualifier1),
.bins_count_1(bins_count_1),
.bins_count_2(bins_count_2),
.bins_count_3(bins_count_3),
.bins_count_4(bins_count_4),
.bins_count_5(bins_count_5),
.bins_count_6(bins_count_6),
.bins_count_7(bins_count_7),
.bins_count_8(bins_count_8),
.bins_count_9(bins_count_9),
.bins_count_10(bins_count_10),
.bins_count_11(bins_count_11),
.bins_count_12(bins_count_12),
.bins_count_13(bins_count_13),
.bins_count_14(bins_count_14),
.bins_count_15(bins_count_15),
.bins_count_16(bins_count_16),
.bins_count_17(bins_count_17),
.bins_count_18(bins_count_18),
.bins_count_19(bins_count_19),
.bins_count_20(bins_count_20),
.bins_count_21(bins_count_21),
.bins_count_22(bins_count_22),
.bins_count_23(bins_count_23),
.bins_count_24(bins_count_24),
.bins_count_25(bins_count_25),
.bins_count_26(bins_count_26),
.bins_count_27(bins_count_27),
.bins_count_28(bins_count_28),
.bins_count_29(bins_count_29),
.bins_count_30(bins_count_30),
.bins_count_31(bins_count_31),
.bins_count_32(bins_count_32),
.HIStogramThre(HIStogramThre),
.PassQualify(PassQualify1),
.FailQualify(FailQualify1),
.FlagQualifyDone(QualifyDone1),
.Distance_Sum(DistanceSum1)
);
/////////////////////////////////////////
MaxDetect MaxDetect_2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.FlagAveDone(FlagAveDone),
.ReCal_badsig(FailQualify),
.ReCal_newupdate(ReCal_newupdate),
.Data(AbsSigChannel2),
.MaxValue(MaxValue2),
.FlagDetectDone(FlagDetectDone2)
);
HistogramGen HistogramGen_2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.Data(AbsSigChannel2),
.MaxValue(MaxValue2),
.FlagDetectDone(FlagDetectDone2),
.FlagQualifier(FlagQualifier2),

.bins_count_1(bins_count2_1),
.bins_count_2(bins_count2_2),
.bins_count_3(bins_count2_3),
.bins_count_4(bins_count2_4),
.bins_count_5(bins_count2_5),
.bins_count_6(bins_count2_6),
.bins_count_7(bins_count2_7),
.bins_count_8(bins_count2_8),
.bins_count_9(bins_count2_9),
.bins_count_10(bins_count2_10),
.bins_count_11(bins_count2_11),
.bins_count_12(bins_count2_12),
.bins_count_13(bins_count2_13),
.bins_count_14(bins_count2_14),
.bins_count_15(bins_count2_15),
.bins_count_16(bins_count2_16),
.bins_count_17(bins_count2_17),
.bins_count_18(bins_count2_18),
.bins_count_19(bins_count2_19),
.bins_count_20(bins_count2_20),
.bins_count_21(bins_count2_21),
.bins_count_22(bins_count2_22),
.bins_count_23(bins_count2_23),
.bins_count_24(bins_count2_24),
.bins_count_25(bins_count2_25),
.bins_count_26(bins_count2_26),
.bins_count_27(bins_count2_27),
.bins_count_28(bins_count2_28),
.bins_count_29(bins_count2_29),
.bins_count_30(bins_count2_30),
.bins_count_31(bins_count2_31),
.bins_count_32(bins_count2_32)
);

Qualifier Qualifier_2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.MaxValue(MaxValue2),
.FlagQualifier(FlagQualifier2),
.bins_count_1(bins_count2_1),
.bins_count_2(bins_count2_2),
.bins_count_3(bins_count2_3),
.bins_count_4(bins_count2_4),
.bins_count_5(bins_count2_5),
.bins_count_6(bins_count2_6),
.bins_count_7(bins_count2_7),
.bins_count_8(bins_count2_8),
.bins_count_9(bins_count2_9),
.bins_count_10(bins_count2_10),
.bins_count_11(bins_count2_11),
.bins_count_12(bins_count2_12),
.bins_count_13(bins_count2_13),
.bins_count_14(bins_count2_14),
.bins_count_15(bins_count2_15),
.bins_count_16(bins_count2_16),
.bins_count_17(bins_count2_17),
.bins_count_18(bins_count2_18),
.bins_count_19(bins_count2_19),
.bins_count_20(bins_count2_20),
.bins_count_21(bins_count2_21),
.bins_count_22(bins_count2_22),
.bins_count_23(bins_count2_23),
.bins_count_24(bins_count2_24),
.bins_count_25(bins_count2_25),
.bins_count_26(bins_count2_26),
.bins_count_27(bins_count2_27),
.bins_count_28(bins_count2_28),
.bins_count_29(bins_count2_29),
.bins_count_30(bins_count2_30),
.bins_count_31(bins_count2_31),
.bins_count_32(bins_count2_32),
.HIStogramThre(HIStogramThre),
.PassQualify(PassQualify2),
.FailQualify(FailQualify2),
.FlagQualifyDone(QualifyDone2),
.Distance_Sum(DistanceSum2)
);
assign PassQualifyPre = PassQualify2 || PassQualify1 ;
assign FailQualifyPre = FailQualify2 || FailQualify1 ;
////////////////////////////////////
DualQuallifier DualQuallifier(
    .clk(ClkChannel2),
    .reset_delay_2(reset_delay_2),
    .ComThre(ComThre),
    .PassQualifyPre(PassQualifyPre),
    .FailQualifyPre(FailQualifyPre),
    .QualifyDoneChannel1(QualifyDone1),
    .QualifyDoneChannel2(QualifyDone2),
    .DistanceSum1(DistanceSum1),
    .DistanceSum2(DistanceSum2),
    .PassQualify(PassQualify),
    .FailQualify(FailQualify)
);
/////////////////////////////////////////
AverageCalculator AverageCalculator_1(
.clk(ClkChannel1),
.reset_delay_2(reset_delay_1),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.data_in(AbsSigChannelOriginal1),
.PassQuality(PassQualify),
.FlagComparatorToAve(FlagComparatorToAve),
.flag_chanel_done(FlagChanelDone1),
.avg_out(AvgOut1)
); ////////ƽ��ֵ����
AverageCalculator AverageCalculator_2(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.FlagEn(FlagEn),
.FlagFrontResult(FlagFrontResult),
.data_in(AbsSigChannel2),
.PassQuality(PassQualify),
.FlagComparatorToAve(FlagComparatorToAve),
.flag_chanel_done(FlagChanelDone2),
.avg_out(AvgOut2)
); ////////ƽ��ֵ����
///////////////////////////////////
Comparator Comparator_2channels(
.clk(ClkChannel2),
.reset_delay_2(reset_delay_2),
.FlagChanelDone_1(FlagChanelDone1),
.FlagChanelDone_2(FlagChanelDone2),
.A(AvgOut1),
.B(AvgOut2),
.FlagEn(FlagEn),
.FlagFrontControl(FlagFrontControl),
.FlagFrontResult(FlagFrontResult),
.FlagWrite(FlagWrite),
.FlagFrontRefresh(FlagFrontRefresh),
.TimesIn(TimesIn),
.FlagCalDone(FlagCalDone),
.FlagGainDone(FlagGainDone),
.FlagComparatorToAve(FlagComparatorToAve),
.FlagComparatorToQua(ReCal_newupdate),
.times(LmsTimes)
);
/////////////////////////////////////
endmodule
