`timescale 1ns/1ps

module tb_processor;

    reg clk;
    reg rst;
    reg [15:0] inst;
    wire [5:0] mem_addr;
    wire mem_read;
    wire [15:0] mem_data_out;
    reg [15:0] mem_data_in;
    wire mem_write;
	 wire [15:0] reg_out0;
	 wire [15:0] reg_out1;
	 wire [15:0] reg_out2;
	 wire [15:0] reg_out3;
	 wire [15:0] reg_out4;
	 wire [15:0] reg_out5;
	 wire [15:0] reg_out6;
	 wire [15:0] reg_out7;

    // Instantiate your ISA module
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
	 
	 

    // Clock generation
    always #5 clk = ~clk;

    initial begin
       // $display("Running integrated ISA test...");
        //$dumpfile("isa_test.vcd");
        //$dumpvars(0, tb_simple_cpu);

        clk = 1;
        rst = 0;
        inst = 16'b0;
        mem_data_in = 16'b0;

        // Reset pulse
        #10;
        rst = 1;

        // ========== Test Program ==========
        // LOAD R1, 0x0A
		  mem_data_in = 16'h5A; // Value from memory
		  
        inst = {3'b000, 3'b000, 3'b000, 7'b0000000};  // opcode=000, dest=R0
         
        #10;
		  // STORE
		  inst = {3'b100, 3'b000, 3'b000, 7'b0000000}; 
		  
		  #10
		  // LOAD
		  inst = {3'b000, 3'b001, 3'b000, 7'b0000000};
		  
		  #10

        // MOVE R2, R1
        inst = {3'b001, 3'b010, 3'b001, 7'b0000000};  // opcode=001, R1 <- R0
        #10;

        // ADD R3, R2
        inst = {3'b010, 3'b010, 3'b001, 7'b0000000};  // R0 = R0 + R1
        #10;

        // XOR R4, R3
        inst = {3'b011, 3'b010, 3'b001, 7'b0000000};  // R0 = R1 ^ R0
        #10;

        // Add more instructions as needed...
        // ================================

        // Allow system to process final instruction
        #20;

     //   $display("Simulation complete.");
        $finish;
    end

endmodule
