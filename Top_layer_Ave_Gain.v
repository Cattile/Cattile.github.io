`timescale 1ns / 1ps
module Top_layer_Ave_Gain(

    input  wire ClkChannel1,
    input  wire ClkChannel2,
    
    input  wire reset_delay_1,
    input  wire reset_delay_2,
    input  wire IGEDone,

    input  wire [13:0] HIStogramThre,
    input  wire [6:0]  ComThre,

    input  wire FlagEnAve,
    input  wire FlagFrontControlAve,
    input  wire FlagFrontResultAve,
    input  wire FlagFrontRefreshAve,
    input  wire FlagWriteAve,
    input  wire signed [12:0] AvgIn,

    input  wire FlagHandAve, // 0:自动控制  1：手动控制
    input  wire FlagAveStart,
    input  wire FlagHandGain,// 
    input  wire FlagGainStart,

    input  wire FlagEnGain,
    input  wire FlagFrontControlGain,
    input  wire FlagFrontResultGain,
    input  wire FlagFrontRefreshGain,
    input  wire FlagWriteGain,
    input  wire signed [7:0] TimesIn,

    input  wire signed [12:0] SigChannelOrigin1,
    input  wire signed [12:0] SigChannelOrigin2,

    output wire signed [12:0] SigChannel1_1,
    output wire signed [12:0] SigChannel1_2,
    output wire signed [12:0] SigChannel2_1,
    output wire signed [12:0] SigChannel2_2,

    output wire signed [12:0] AvgOut1_Ave,
    output wire signed [12:0] AvgOut2_Ave,
    output wire signed [12:0] LMSTimes2_Ave,

    output wire signed [17:0] AvgOut1_Gain,
    output wire signed [17:0] AvgOut2_Gain,
    output wire signed [7:0]  LmsTimes_Gain,

    output wire [13:0] DistanceSum1,
    output wire [13:0] DistanceSum2,

    output wire FlagAveDone,

    output wire FlagCalDone,
    output wire PassQualify
    
);
    wire signed [12:0] SigChannelAve1;
    wire signed [12:0] SigChannelAve2;

    wire FlagAveStartOut;
    wire FlagGainStartOut;
///////////////////////////
control_switch u_control_switch(
    .FlagHandAve (FlagHandAve),// 0:自动控制  1：手动控制
    .FlagAveStart(FlagAveStart),
    .FlagIGEDone (IGEDone),

    .FlagHandGain (FlagHandGain),// 0:自动控制  1：手动控制 
    .FlagGainStart(FlagGainStart),
    .FlagAveDone  (FlagAveDone),

    .FlagAveStartOut (FlagAveStartOut),
    .FlagGainStartOut(FlagGainStartOut)
);
///////////////////////////
Top_layer_Ave u_Top_layer_Ave (
    .ClkChannel1          (ClkChannel1),          // 输入：时钟通道1
    .ClkChannel2          (ClkChannel2), 
    .reset_delay_1        (reset_delay_1),          // 输入：时钟通道2
    .reset_delay_2        (reset_delay_2),                // 输入：复位
    .IGEDone              (FlagAveStartOut),              // 输入：IGE完成信号

    .FlagEn               (FlagEnAve),               // 输入：使能信号
    .FlagFrontControl     (FlagFrontControlAve),     // 输入：强制退出前台
    .FlagFrontResult      (FlagFrontResultAve),      // 输入：使用前台结果
    .FlagFrontRefresh     (FlagFrontRefreshAve),     // 输入：刷新前台结果
    .FlagWrite            (FlagWriteAve),            // 输入：写入校准值
    .AvgIn                (AvgIn),                // 输入：均值输入

    .SigChannelOriginal1  (SigChannelOrigin1),    // 输入：原始信号通道1
    .SigChannelOriginal2  (SigChannelOrigin2),    // 输入：原始信号通道2

    .SigChannel1          (SigChannelAve1),          // 输出：校准后信号通道1
    .SigChannelLms2       (SigChannelAve2),       // 输出：校准后信号通道2（LMS）
    
    .AvgOut1              (AvgOut1_Ave),             // 输出：均值输出
    .AvgOut2              (AvgOut2_Ave),             // 输出：均值输出
    .LMSTimes2            (LMSTimes2_Ave),                       // 输出：LMS增益
    
    .FlagAveDone          (FlagAveDone)           // 输出：均值校准完成标志
);
///////////////////////////
Top_layer_Gain u_Top_layer_Gain 
(
    .ClkChannel1        (ClkChannel1),        // 输入时钟通道1
    .ClkChannel2        (ClkChannel2), 
    .reset_delay_1      (reset_delay_1),         // 输入时钟通道2
    .reset_delay_2      (reset_delay_2),              // 异步复位
    .HIStogramThre      (HIStogramThre),      // 阈值输入
    .ComThre            (ComThre),            // 阈值输入
    .FlagAveDone        (FlagGainStartOut), 

    .FlagEn             (FlagEnGain),             // 校准使能信号
    .FlagFrontControl   (FlagFrontControlGain),   // 强制退出前台
    .FlagFrontResult    (FlagFrontResultGain),    // 使用前台结果
    .FlagFrontRefresh   (FlagFrontRefreshGain),   // 刷新前台结果
    .FlagWrite          (FlagWriteGain),          // 写入校准值
    .TimesIn            (TimesIn),            // 校准次数输入

    .SigChannelOriginal1(SigChannelAve1),// 原始信号1输入
    .SigChannelOriginal2(SigChannelAve2),// 原始信号2输入

    .PassQualify        (PassQualify),        // 输出：校准是否合格
    .FlagCalDone        (FlagCalDone),        // 输出：校准完成标志

    .AvgOut1            (AvgOut1_Gain),             // 输出：均值输出
    .AvgOut2            (AvgOut2_Gain),             // 输出：均值输出
    .LmsTimes           (LmsTimes_Gain), 
    .DistanceSum1       (DistanceSum1),        // 输出：距离和
    .DistanceSum2       (DistanceSum2),        // 输出：距离和

    .SigChannel1_1      (SigChannel1_1), 
    .SigChannel1_2      (SigChannel1_2),       // 校准后信号1输出
    .SigChannel2_1      (SigChannel2_1),         // 校准后信号2输出
    .SigChannel2_2      (SigChannel2_2)
);
///////////////////////////
endmodule