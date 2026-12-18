`timescale 1ns / 1ps

module top(
    input wire clk,
    output wire tx
    );
    
    reg [9:0] baud_count = 0;
    reg [19:0] start_count = 0;
    parameter data = 8'h41;
    
    always @(posedge clk) begin
        if (baud_count == 867)
            baud_count <= 0;
        else
            baud_count <= baud_count + 1;
    end
    
    wire baud_tick = (baud_count == 867);
    
    always @(posedge clk) begin
        if (start_count == 999999)
            start_count <= 0;
        else
            start_count <= start_count + 1;
    end
    
    wire start_tick = (start_count == 999999);
    
    
    uart_tx tx_test (
        .clk(clk),
        .tick(baud_tick),
        .start(start_tick),
        .data(data),
        .tx(tx),
        .busy()
    );
        
endmodule
