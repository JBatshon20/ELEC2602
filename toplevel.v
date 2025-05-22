// Top level module build for instantiation*
module toplevel(
	input clk,
	input rst,
	input [3:0] sel,
	output [15:0] reg_val,
	output [63:0] p_cunt,
	);
	
    isa balls (
		.clk(clk),
		.rst(rst),
		.inst(inst),
		.mem_data_in(mem_data_in),
		.mem_addr(mem_addr),
		.mem_read(mem_read),
		.mem_data_out(mem_data_out),
		.mem_write(mem_write),
		.reg_out0(reg_out0),
		.reg_out1(reg_out1),
		.reg_out2(reg_out2),
		.reg_out3(reg_out3),
		.reg_out4(reg_out4),
		.reg_out5(reg_out5),
		.reg_out6(reg_out6),
		.reg_out7(reg_out7)
    );
	 
	 s_ram ram(
		.clk(clk),
		.addr(mem_addr),
		.data_in(mem_data_out),
		.read_en(mem_read),
		//.p_cunt(p_cunt),*
		//.Op(inst),*
		.write_en(mem_write),
		.data_out(mem_data_in),
	);
	
	reg_reader rd(
		.reg0(reg_out0),
		.reg1(reg_out1),
		.reg2(reg_out2),
		.reg3(reg_out3),
		.reg4(reg_out4),
		.reg5(reg_out5),
		.reg6(reg_out6),
		.reg7(reg_out7),
		.sel(sel),
		.value(val), //Register value readed, will be place in HEX Decoder to display on FPGA (I haven't complete those module yet).
	);
	
	p_cunt cunt(
		.clk(clk),
		.rst(rst),
		.pc(p_cunt)
	);

		
	 