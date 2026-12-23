`timescale 1ns / 1ps

module top(
    input wire clk,
    input wire rx,
    output wire tx
    );

    parameter data = 8'h41;
    
    wire baud_tick;
    wire start_tick;
    
    baud baud_test (
        .clk(clk),
        .baud_tick(baud_tick),
        .start_tick(start_tick)
    );
    
    uart_tx tx_test (
        .clk(clk),
        .tick(baud_tick),
        .start(start_tick),
        .data(data),
        .tx(tx),
        .busy()
    );
        
endmodule
