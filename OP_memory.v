module OP_memory (
    input [5:0] addr,           // From program counter
    output reg [15:0] inst      // Output instruction
);

    reg [15:0] instruction_mem [0:63]; // 64 x 16-bit words

    initial begin
        //$readmemh("program.hex", instruction_mem); // or .mem, .dat, etc.
		  instruction_mem[0] = 16'b1010000000001000; //LDI R0 8
		  instruction_mem[1] = 16'b1000000000000000; //ST R0 0x0000
		  instruction_mem[2] = 16'b0001000000000000; //LD 0x0000 R4 (move from R0 to R4 through datamem)
		  instruction_mem[3] = 16'b0010101000000000; //MOV R2 R4
		  instruction_mem[4] = 16'b1100100000000000; //LSL R2
		  instruction_mem[5] = 16'b1111000000000000; //LSR R4
    end

    always @(*) begin
        inst = instruction_mem[addr];
    end

endmodule