module hex_decoder (
    input  [15:0] in,
    output [6:0] seg0,  // Rightmost digit (least significant nibble)
    output [6:0] seg1,
    output [6:0] seg2,
    output [6:0] seg3   // Leftmost digit (most significant nibble)
);

    // Extract each nibble
    wire [3:0] digit0 = in[3:0];
    wire [3:0] digit1 = in[7:4];
    wire [3:0] digit2 = in[11:8];
    wire [3:0] digit3 = in[15:12];

    // Decode each digit to 7-segment
    hex_digit_to_7seg d0(.hex(digit0), .seg(seg0));
    hex_digit_to_7seg d1(.hex(digit1), .seg(seg1));
    hex_digit_to_7seg d2(.hex(digit2), .seg(seg2));
    hex_digit_to_7seg d3(.hex(digit3), .seg(seg3));

endmodule