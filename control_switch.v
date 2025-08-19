module control_switch(
    input  wire FlagHandAve, // 0:自动控制  1：手动控制
    input  wire FlagAveStart,
    input  wire FlagIGEDone,

    input  wire FlagHandGain,// 0:自动控制  1：手动控制 
    input  wire FlagGainStart,
    input  wire FlagAveDone,

    output wire FlagAveStartOut,
    output wire FlagGainStartOut
);
    assign FlagAveStartOut = FlagHandAve ? FlagAveStart : FlagIGEDone;
    assign FlagGainStartOut = FlagHandGain ? FlagGainStart : FlagAveDone;
    
endmodule
    