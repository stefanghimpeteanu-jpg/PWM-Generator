`timescale 1ns / 1ps

module testbench();
logic clk,reset;
logic out0,out1,out25,out50,out75,out99,out100;

PWM DUT0(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(0),
     .out(out0)
);
PWM DUT1(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(5),
     .out(out1)
);
PWM DUT25(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(125),
     .out(out25)
);
PWM DUT50(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(250),
     .out(out50)
);
PWM DUT75(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(375),
     .out(out75)
);
PWM DUT99(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(495),
     .out(out99)
);

PWM DUT100(
     .clk(clk),
     .reset(reset),
     .limit_period(500),
     .limit_duty_cycle(500),
     .out(out100)
);
initial begin
   clk=0;
   forever #1 clk=~clk;
end

initial begin
   reset=1;
   @(negedge clk);
   reset=0; 
   repeat(3000) @(negedge clk);
   $stop();
end  
endmodule
