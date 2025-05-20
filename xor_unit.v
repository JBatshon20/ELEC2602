module xor_unit (
    input [16:0] a,         // First operand
    input [16:0] b,         // Second operand
    output [16:0] result    // XOR result
);
    assign result = a ^ b; // Bitwise XOR
endmodule
