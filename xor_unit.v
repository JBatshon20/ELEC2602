module xor_unit (
    input [7:0] a,         // First operand
    input [7:0] b,         // Second operand
    output [7:0] result    // XOR result
);
    assign result = a ^ b; // Bitwise XOR
endmodule
