`timescale 1ns / 1ps

module counter(
        input logic clk,reset,
        output logic [29:0] out
    );
    always_ff @(posedge clk) begin
    if(reset == 1)
        out <= 0;
    else
        out <= out + 1;  
end

endmodule
