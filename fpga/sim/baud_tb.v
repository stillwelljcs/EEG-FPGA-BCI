`timescale 1ns / 1ps

module baud_tb;
    reg clk = 0;
    wire tick;
    
    baud dut (.clk(clk), .tick(tick));
    
    always #5 clk = ~clk;
    
    initial #30000 $finish;
endmodule
