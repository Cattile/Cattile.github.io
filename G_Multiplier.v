`timescale 1ns / 1ps
module Multiplier(
input  wire  clk,
input  wire  reset_delay_2,
input  wire  signed [12:0] SineWave,
input  wire  signed [7:0]  CorrectTimes,
output reg   signed [19:0] Result
);

integer i ;
integer n ;
reg Sign1;
reg Sign2;
reg  [18:0] MulBuffer [6:0] ;
reg  [18:0] SumBuffer [1:0] ;
wire [19:0] SigChannelBuffer;
wire [11:0] SineWaveAbs;  
wire [6:0]  CorrectTimesAbs;   

assign SineWaveAbs = SineWave>=0? SineWave:-SineWave;
assign CorrectTimesAbs = CorrectTimes>=0? CorrectTimes:-CorrectTimes;


always @( posedge clk or negedge reset_delay_2 ) begin
        if ( !reset_delay_2 ) begin
            Sign1 <= 0;
            Sign2 <= 0;
        end else begin 
            Sign1 <= SineWave[12] ^ CorrectTimes[7];
            Sign2 <= Sign1;
        end 
end 
         
always @( posedge clk or negedge reset_delay_2) begin
      if ( !reset_delay_2 ) begin
         for ( i=0 ; i<7 ; i=i+1 ) begin
              MulBuffer [i] <= 0 ;
         end 
      end else begin 
         for ( n=0 ; n<7 ; n=n+1 ) begin
             if ( CorrectTimesAbs[n] == 1) begin
                MulBuffer [n] <= SineWaveAbs << n ;
             end else begin 
                MulBuffer [n] <= 0 ;
             end
         end 
      end 
end    

always @( posedge clk or negedge reset_delay_2) begin
      if ( !reset_delay_2 ) begin
         SumBuffer [0] <= 0 ;
         SumBuffer [1] <= 0 ;
         SumBuffer [2] <= 0 ;
         SumBuffer [3] <= 0 ;
      end else begin 
         SumBuffer [0] <= MulBuffer[0] + MulBuffer[1] + MulBuffer[2] + MulBuffer[3]  ;
         SumBuffer [1] <= MulBuffer[4] + MulBuffer[5] + MulBuffer[6]  ;
      end 
end 


assign SigChannelBuffer = SumBuffer [0] + SumBuffer [1]  ;

always @( posedge clk or negedge reset_delay_2 ) begin
       if ( !reset_delay_2 ) begin
           Result <= 0; 
       end else if ( Sign2 ) begin
           Result <= -SigChannelBuffer;
       end else begin
           Result <= SigChannelBuffer ;
       end 
end 

endmodule

