module OP_memory (
    input [5:0] addr,           // From program counter
    output reg [15:0] inst      // Output instruction
);

    reg [15:0] instruction_mem [0:63]; // 64 x 16-bit words

    initial begin
        $readmemh("program.hex", instruction_mem); // or .mem, .dat, etc.
    end

    always @(*) begin
        inst = instruction_mem[addr];
    end

endmodule