`timescale 1ns / 1ps

module baud (
    input wire clk,
    output reg baud_tick = 0,
    output reg start_tick = 0
    );
    
    reg [9:0] baud_count = 0;
    reg [19:0] start_count = 0;
    
    always @(posedge clk) begin
        if(start_count == 999999) begin
            start_count <= 0;
            start_tick <= 1;
        end
        else begin
           start_count <= start_count + 1;
           start_tick <= 0;
        end
    end
    
    always @(posedge clk) begin
        if (baud_count == 867) begin
            baud_count <= 0;
            baud_tick <= 1'b1;
        end else begin
            baud_count <= baud_count + 1;
            baud_tick <= 0;
        end
   end
   
endmodule
