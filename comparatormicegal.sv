`timescale 1ns / 1ps

module comparatormicegal(
       input logic [29:0] in0,in1,
       output logic out
    );
    assign out=(in0<=in1);
endmodule
