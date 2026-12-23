// Hobby servo PWM driver for Basys 3 (100 MHz clock)
// Position is set by sw[7:0]: 0 = one end, 255 = other end.
//
// Standard hobby servo signal:
//   period = 20 ms (50 Hz)
//   pulse  = 1.0 ms (0 deg) ... 2.0 ms (180 deg), 1.5 ms = center
// Some servos (e.g. SG90) accept ~0.5-2.5 ms for full travel; widen
// PULSE_MIN/PULSE_MAX carefully if yours doesn't reach the ends.

module servo_simple (
    input  wire clk,     
    input  wire sw,      
    output wire servo    // Pmod JA1
);
    reg [21:0] counter = 0;

    always @(posedge clk) begin
        if (counter == 2_000_000 - 1)
            counter <= 0;
        else
            counter <= counter + 1;
    end

    wire [21:0] width = sw ? 200_000 : 50000;

    assign servo = (counter < width);
endmodule
