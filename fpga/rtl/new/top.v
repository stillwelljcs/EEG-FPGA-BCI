`timescale 1ns / 1ps

module top(
    input wire clk,
    input wire rx,
    output wire tx,
    output wire servo
    );
    
    wire baud_tick;
    wire start_tick;
    wire valid;
    wire [7:0] data;
    reg sig = 0;
    
    baud baud_test (
        .clk(clk),
        .baud_tick(baud_tick),
        .start_tick(start_tick)
    );
    
    uart_tx tx_test (
        .clk(clk),
        .tick(baud_tick),
        .start(valid),
        .data(data),
        .tx(tx),
        .busy()
    );
    
    uart_rx rx_test (
        .clk(clk),
        .rx(rx),
        .valid(valid),
        .data(data)
    );
    
    servo_pwm servo_test (
        .clk(clk),
        .sig(sig),
        .servo(servo)
    );
    
    always @(posedge clk) begin
    
        if (valid) begin
            if (data == "L") begin
                sig <= 1'b1;
            end
            if (data == "R") begin
                sig <= 1'b0;
            end
        end
        
    end
        
endmodule
