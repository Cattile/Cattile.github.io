`timescale 1ns / 1ps
module TAG_TOP_layer_Ave_Gain_Skew(
    input  wire ClkChannel1,
    input  wire ClkChannel2,
    input  wire reset_n_clk1,
    input  wire reset_n_clk2,

    input  wire IGEDone,

    input  wire [13:0] HIStogramThre,
    input  wire [6:0]  ComThre,

    //-----------------------------Ave control------------------------------//
    input  wire FlagEnAve,
    input  wire FlagFrontControlAve,
    input  wire FlagFrontResultAve,
    input  wire FlagFrontRefreshAve,
    input  wire FlagWriteAve,//不启用
    input  wire signed [12:0] AvgIn,
    input  wire FlagHandAve,
    input  wire FlagAveStart,
    //-----------------------------Gain control-----------------------------//
    input  wire FlagEnGain,
    input  wire FlagFrontControlGain,
    input  wire FlagFrontResultGain,
    input  wire FlagFrontRefreshGain,
    input  wire FlagWriteGain,
    input  wire signed [7:0] TimesIn,
    input  wire FlagHandGain,
    input  wire FlagGainStart,
    //-----------------------------Time control-----------------------------//
    input              i_flag_control_mode,
    input              i_flag_force_module_work,
    input              i_flag_time_cal_rst_p,
    input              flag_update_direction,
    input              i_flag_foreground_stop,
    input              i_flag_use_FSL,
    input              i_flag_refresh_FSL,
    input     [5:0]    iv_spi_skew_set_1,
    input     [5:0]    iv_spi_skew_set_2,
    input              i_flag_spi_skew_set_1,
    input              i_flag_spi_skew_set_2,
    //----------------------------------------------------------------------//

    input  wire signed [12:0] SigChannelOrigin1,
    input  wire signed [12:0] SigChannelOrigin2,

    output wire signed [12:0] SigChannel1,
    output wire signed [12:0] SigChannel2,
    output wire PassQualify,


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

    output       [5:0]          tt_skew_cal_1,
    output       [5:0]          tt_skew_cal_2
);

    wire signed [12:0] SigChannelAve1;
    wire signed [12:0] SigChannelAve2;
    
    wire signed [12:0] SigChannel1_2;
    wire signed [12:0] SigChannel2_2;


    ///////////////////////////
    Top_layer_Ave_Gain Top_layer_Ave_Gain(
    
        .ClkChannel1(ClkChannel1),
        .ClkChannel2(ClkChannel2),
        .reset_delay_1(reset_n_clk1),
        .reset_delay_2(reset_n_clk2),
        .IGEDone(IGEDone),
    
        .FlagHandAve   (FlagHandAve),// 0:自动控制  1：手动控制
        .FlagAveStart  (FlagAveStart),
        .FlagHandGain  (FlagHandGain),
        .FlagGainStart (FlagGainStart),
    
        .HIStogramThre(HIStogramThre),
        .ComThre(ComThre),
    
        .FlagEnAve(FlagEnAve),
        .FlagFrontControlAve(FlagFrontControlAve),
        .FlagFrontResultAve(FlagFrontResultAve),
        .FlagFrontRefreshAve(FlagFrontRefreshAve),
        .FlagWriteAve(FlagWriteAve),
        .AvgIn(AvgIn),
    
        .FlagEnGain(FlagEnGain),
        .FlagFrontControlGain(FlagFrontControlGain),
        .FlagFrontResultGain(FlagFrontResultGain),
        .FlagFrontRefreshGain(FlagFrontRefreshGain),
        .FlagWriteGain(FlagWriteGain),
        .TimesIn(TimesIn),
    
        .SigChannelOrigin1(SigChannelOrigin1),
        .SigChannelOrigin2(SigChannelOrigin2),
    
        .SigChannel1_1      (SigChannel1),        // 校准后信号1输出
        .SigChannel1_2      (SigChannel1_2),        // 校准后信号1输出
        .SigChannel2_1      (SigChannel1),
        .SigChannel2_2      (SigChannel2),
        
        .AvgOut1_Ave        (AvgOut1_Ave),
        .AvgOut2_Ave        (AvgOut2_Ave),
        .LMSTimes2_Ave      (LMSTimes2_Ave),

        .AvgOut1_Gain       (AvgOut1_Gain),
        .AvgOut2_Gain       (AvgOut2_Gain),
        .LmsTimes_Gain      (LmsTimes_Gain),
        .DistanceSum1       (DistanceSum1),
        .DistanceSum2       (DistanceSum2),

        .FlagAveDone        (FlagAveDone),
        .FlagCalDone(FlagCalDone),
        .PassQualify(PassQualify)
        
    );

    ///////////////////////////
    T_time_skew_update time_skew_update(
        .clk_2G_1(ClkChannel1),          //input
        .clk_2G_2(ClkChannel2),          //input
        .i_reset_n_clk1(reset_n_clk1),          //input
        .i_reset_n_clk2(reset_n_clk2),          //input
        
        .iv_channel1(SigChannel1_2),        //input      signed [12:0]    
        .iv_channel2(SigChannel2_2),        //input      signed [12:0]         
        
        .i_flag_AG_DONE(FlagCalDone),
        .i_flag_control_mode(i_flag_control_mode),
        .i_flag_force_module_work(i_flag_force_module_work),
        .i_flag_time_cal_rst_p(i_flag_time_cal_rst_p),

        .i_flag_update_direction(flag_update_direction),      //input
        .i_flag_foreground_stop(i_flag_foreground_stop),
        .iv_spi_skew_set_1(iv_spi_skew_set_1),
        .iv_spi_skew_set_2(iv_spi_skew_set_2),
        .i_flag_spi_skew_set_1(i_flag_spi_skew_set_1),
        .i_flag_spi_skew_set_2(i_flag_spi_skew_set_2),
        .i_flag_use_FSL(i_flag_use_FSL),
        .i_flag_refresh_FSL(i_flag_refresh_FSL),

        .tt_skew_cal_1(tt_skew_cal_1),    //output [5:0]   
        .tt_skew_cal_2(tt_skew_cal_2)    //output [5:0]    
    );   

endmodule
