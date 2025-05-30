    module isa (
    input clk,
    input rst,
    input [15:0] inst,
    input [15:0] mem_data_in,
    output reg [5:0] mem_addr,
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
    // 8 x 16 bit registers
    reg [15:0] regs [0:7];

    wire [2:0] opcode = inst[15:13];
    wire [2:0] dest = inst[12:10];
    wire [2:0] source = inst[9:7];
    wire [5:0] addr   = inst[6:1];
	 
    //reg [15:0] alu_result; //discarded

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            regs[0] <= 0; regs[1] <= 0; regs[2] <= 0; regs[3] <= 0;
            regs[4] <= 0; regs[5] <= 0; regs[6] <= 0; regs[7] <= 0;
            //mem_read <= 0;
            mem_write <= 0;
            mem_addr <= 0;
            mem_data_out <= 0;
        end else begin
            //mem_read <= 0;
            mem_write <= 0;
            mem_data_out <= 0;
            

            case (opcode)
                3'b000: begin // LOAD
                    //if(mem_read) begin
							regs[dest] <= mem_data_in;
							//end
                end
                3'b001: begin // MOVE
                    regs[dest] <= regs[source];
                end
                3'b010: begin // ADD
                    regs[dest] <= regs[dest] + regs[source];
                    //regs[dest] <= alu_result;
                    //mem_addr <= addr;
                    //mem_data_out <= alu_result;
                    //mem_write <= 1;
                end
                3'b011: begin // XOR
                    regs[dest] <= regs[dest] ^ regs[source];
                    //regs[dest] <= alu_result;
                    //mem_addr <= addr;
                    //mem_data_out <= alu_result;
                    //mem_write <= 1;
                end
                3'b100: begin // STORE
                    mem_addr <= addr;
                    mem_write <= 1;
						  //mem_read <= 0;
						  mem_data_out <= regs[source];
                end
                3'b101: begin // LOADI: zero‐extend 10-bit immediate (1024 in decimnal)
                    regs[dest] <= {6'b0, inst[9:0]};
                end
					 3'b110: begin // Shift left
						  regs[dest] <= regs[dest] << 1;
					 end
					 3'b111: begin // Shift right
						  regs[dest] <= regs[dest] >> 1;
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
