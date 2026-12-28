`timescale 1ns / 1ps

module uart_rx_tb;

    reg clk = 0;
    reg rx = 1'b1;
    wire valid;
    wire [7:0] data;
    
    uart_rx dut (
        .clk(clk), 
        .rx(rx),
        .valid(valid),
        .data(data)
        );
    
    always #5 clk = ~clk;
    
    localparam BIT = 10*868;
    
    task send_byte(input [7:0] b);
        integer i;
        begin
            rx = 1'b0; #BIT;
            for (i = 0; i < 8; i = i + 1) begin
                rx = b[i]; #BIT;
            end
            rx = 1'b1; #BIT;
        end
    endtask
    
    initial begin
        #1000;
        send_byte(8'h4C);
        send_byte(8'h52);
        #20000;
        $finish;
    end
    
    always @(posedge clk)
        if (valid) $display("got %h (%c)", data, data);
endmodule
