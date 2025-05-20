module isa (
    input clk,
    input rst,
    input [15:0] inst,
    input [15:0] mem_data_in,
    output reg [5:0] mem_addr,
    output reg mem_read,
    output reg mem_write,
    output reg [15:0] mem_data_out,
    output [15:0] reg_out0,
    output [15:0] reg_out1,
    output [15:0] reg_out2,
    output [15:0] reg_out3,
    output [15:0] reg_out4,
    output [15:0] reg_out5,
    output [15:0] reg_out6,
    output [15:0] reg_out7
);

    reg [15:0] regs [0:7];

    wire [1:0] opcode = inst[15:14];
    wire [2:0] source = inst[13:11];
    wire [2:0] dest   = inst[10:8];
    wire [5:0] addr   = inst[7:2];

    reg [15:0] alu_result;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            regs[0] <= 0; regs[1] <= 0; regs[2] <= 0; regs[3] <= 0;
            regs[4] <= 0; regs[5] <= 0; regs[6] <= 0; regs[7] <= 0;
            mem_read <= 0;
            mem_write <= 0;
            mem_addr <= 0;
            mem_data_out <= 0;
        end else begin
            mem_read <= 0;
            mem_write <= 0;
            mem_data_out <= 0;
            alu_result <= 0;

            case (opcode)
                2'b00: begin // LOAD
                    mem_addr <= addr;
                    mem_read <= 1;
                    regs[dest] <= mem_data_in;
                end
                2'b01: begin // MOVE
                    regs[dest] <= regs[source];
                end
                2'b10: begin // ADD
                    alu_result <= regs[dest] + regs[source];
                    regs[dest] <= alu_result;
                    mem_addr <= addr;
                    mem_data_out <= alu_result;
                    mem_write <= 1;
                end
                2'b11: begin // XOR
                    alu_result <= regs[dest] ^ regs[source];
                    regs[dest] <= alu_result;
                    mem_addr <= addr;
                    mem_data_out <= alu_result;
                    mem_write <= 1;
                end
                default: ;
            endcase
        end
    end

    assign reg_out0 = regs[0];
    assign reg_out1 = regs[1];
    assign reg_out2 = regs[2];
    assign reg_out3 = regs[3];
    assign reg_out4 = regs[4];
    assign reg_out5 = regs[5];
    assign reg_out6 = regs[6];
    assign reg_out7 = regs[7];

endmodule
