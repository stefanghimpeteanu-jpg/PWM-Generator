`timescale 1ns / 1ps

module or_gate(
      input logic in0, in1,
      output logic out
    );
    assign out=in0|in1;
endmodule
