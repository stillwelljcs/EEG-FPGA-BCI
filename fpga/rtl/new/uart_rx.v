`timescale 1ns / 1ps

module uart_rx(
    input wire clk,
    input wire rx,
    output reg valid = 0,
    output reg [7:0] data = 8'd0
    );
    
    localparam IDLE = 2'd0, START = 2'd1, DATA = 2'd2, STOP = 2'd3;
    
    reg rx_sync1 = 1;
    reg rx_sync2 = 1;
    reg [1:0] state = 2'd0;
    reg [9:0] count = 10'd0;
    reg [2:0] index = 3'd0;
    reg [7:0] shift = {8{1'b1}};
    
    always @(posedge clk) begin
        valid <= 0;
        rx_sync1 <= rx;
        rx_sync2 <= rx_sync1;
        case(state)
            IDLE: begin
                if (rx_sync2 == 0) begin
                    count <= 0;
                    state <= START; 
                end
            end
            START: begin
                if (count == 433) begin
                    if(!rx_sync2) begin
                        index <= 0;
                        count <= 0;
                        state <= DATA;
                    end else begin
                        state <= IDLE;
                    end
                end else begin
                    count <= count + 1;
                end
            end
            DATA: begin
                if (count == 867) begin
                    count <= 0;
                    shift <= {rx_sync2, shift[7:1]};
                    if (index == 7) begin
                        index <= 0;
                        state <= STOP;
                    end
                    else begin
                        index <= index + 1;
                    end
                end
                else begin
                    count <= count + 1;
                end
            end
            STOP: begin
            if (count == 867) begin
                if (rx_sync2) begin
                    data <= shift;
                    valid <= 1;
                end
                count <= 0;
                state <= IDLE;
            end else begin
                count <= count + 1;
            end
            end
         endcase
    end
    
endmodule