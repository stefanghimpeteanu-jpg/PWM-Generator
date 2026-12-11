`timescale 1ns / 1ps

module PWM(
        input logic clk,reset,
        input logic [29:0] limit_period,limit_duty_cycle,
        output logic out
    );
    
   logic [29:0] w0,w1,w2;
   comparatormicegal cme(
      .in0(limit_period-1),
      .in1(w0),
      .out(w1)
   );
   or_gate o(
      .in0(reset),
      .in1(w1),
      .out(w2)
   );
   counter c(
      .clk(clk),
      .reset(w2),
      .out(w0)
   );
   comparatormare cm(
      .in0(limit_duty_cycle),
      .in1(w0),
      .out(out)
   );
endmodule
