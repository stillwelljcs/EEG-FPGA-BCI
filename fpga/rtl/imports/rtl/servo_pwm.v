module servo_pwm (
    input  wire clk,     
    input  wire sig,      
    output wire servo    // Pmod JA1
);
    reg [21:0] counter = 0;

    always @(posedge clk) begin
        if (counter == 2_000_000 - 1)
            counter <= 0;
        else
            counter <= counter + 1;
    end

    wire [21:0] width = sig ? 200_000 : 75000;

    assign servo = (counter < width);
endmodule
