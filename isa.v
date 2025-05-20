module isa (
    input clk,                       // Clock signal
    input rst,                 	    // Reset signal
    input [15:0] inst,    			    // 16-bit instruction input
    input [7:0] mem_data_in,         // Data from memory (for LOAD)
    output reg [5:0] mem_addr,       // Memory address to read from
    output reg mem_read,             // Memory read control signal
    output [15:0] reg_out0,           // Outputs for observing register values
    output [15:0] reg_out1,
    output [15:0] reg_out2,
    output [15:0] reg_out3,
    output [15:0] reg_out4,
    output [15:0] reg_out5,
    output [15:0] reg_out6,
    output [15:0] reg_out7
);

    // Register file: 16 registers of 8 bits each
    reg [15:0] regs [0:7];

    // Extract instruction fields
    wire [1:0] opcode = inst[0:1];   // First 2 bits: opcode
    wire [2:0] dest   = inst[5:7];    // Next 3 bits: destination register
    wire [2:0] source = inst[2:4];     // Next 3 bits: source register
    wire [5:0] addr   = inst[8:13];     // Next 6 bits: memory address (for LOAD)
                                        // Last 2 bits: unused

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Reset all registers and control signals
            regs[0] <= 0;
            regs[1] <= 0;
            regs[2] <= 0;
            regs[3] <= 0;
            regs[4] <= 0;
            regs[5] <= 0;
            regs[6] <= 0;
            regs[7] <= 0;
            mem_read <= 0;
            mem_addr <= 0;
        end else begin
            // Default state: no memory read unless LOAD is triggered
            mem_read <= 0;

            case (opcode)
                2'b00: begin // LOAD
                    mem_addr <= addr;        // Set memory address
                    mem_read <= 1;           // Trigger memory read
                    regs[dest] <= mem_data_in; // Load data into destination register
                end

                2'b01: begin // MOVE
                    regs[dest] <= regs[source]; // Copy source value into dest register
                end

                2'b10: begin // ADD
                    regs[dest] <= regs[dest] + regs[source]; // Add source to dest
                end

                2'b11: begin // XOR
                    regs[dest] <= regs[dest] ^ regs[source]; // XOR source with dest
                end

                default: ; // NOP or invalid instruction
            endcase
        end
    end

    // Assign register outputs for observation
    assign reg_out0 = regs[0];
    assign reg_out1 = regs[1];
    assign reg_out2 = regs[2];
    assign reg_out3 = regs[3];
    assign reg_out4 = regs[4];
    assign reg_out5 = regs[5];
    assign reg_out6 = regs[6];
    assign reg_out7 = regs[7];

endmodule
