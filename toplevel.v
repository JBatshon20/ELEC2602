module toplevel(
    input clk,
    input rst,
    input [2:0] sel,
    output [15:0] val,
	 output [5:0] pc
);
    // Register outputs
    wire [15:0] reg_out0, reg_out1, reg_out2, reg_out3;
    wire [15:0] reg_out4, reg_out5, reg_out6, reg_out7;

    // Program counter
    wire [5:0] p_cunt;
	 assign pc = p_cunt;
    // Instruction from OP_memory
    wire [15:0] inst;

    // Data memory interface
    wire [15:0] mem_data_in, mem_data_out;
    wire [5:0] mem_addr;
    wire mem_read, mem_write;

    // Instruction memory (OP_memory)
    OP_memory imem (
        .addr(p_cunt),
        .inst(inst)
    );

    // Program Counter
    p_cunts pc_unit (
        .clk(clk),
        .rst(rst),
        .pc(p_cunt)
    );

    // ISA CPU core
    isa cpu (
        .clk(clk),
        .rst(rst),
        .inst(inst),
        .mem_data_in(mem_data_in),
        .mem_addr(mem_addr),
        .mem_write(mem_write),
        .mem_data_out(mem_data_out),
        .reg_out0(reg_out0),
        .reg_out1(reg_out1),
        .reg_out2(reg_out2),
        .reg_out3(reg_out3),
        .reg_out4(reg_out4),
        .reg_out5(reg_out5),
        .reg_out6(reg_out6),
        .reg_out7(reg_out7)
    );

    // Data Memory
    s_ram ram (
        .clk(clk),
        .addr(mem_addr),
        .data_in(mem_data_out),
		  .inst(inst),
        //.read_en(mem_read),
        .write_en(mem_write),
        .data_out(mem_data_in)
    );

    // Register output selector
    reg_reader rd (
        .reg0(reg_out0),
        .reg1(reg_out1),
        .reg2(reg_out2),
        .reg3(reg_out3),
        .reg4(reg_out4),
        .reg5(reg_out5),
        .reg6(reg_out6),
        .reg7(reg_out7),
        .sel(sel),
        .value(val)
    );

endmodule
