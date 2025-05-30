`timescale 1ns/1ps

module tb_processor;

    reg clk;
    reg rst;

    // Wires for program counter and instruction memory
    wire [5:0] pc;
    wire [15:0] inst;

    // Wires for memory interface
    wire [5:0] mem_addr;
    wire mem_write;
    wire [15:0] mem_data_out;
    wire [15:0] mem_data_in;

    // Wires for register outputs
    wire [15:0] reg_out0, reg_out1, reg_out2, reg_out3;
    wire [15:0] reg_out4, reg_out5, reg_out6, reg_out7;

    // Generate clock
    initial clk = 0;
    always #5 clk = ~clk;

    // Instantiate program counter
    p_cunts pc_unit (
        .clk(clk),
        .rst(rst),
        .pc(pc)
    );

    // Instantiate instruction memory
    OP_memory imem (
        .addr(pc),
        .inst(inst)
    );

    // Instantiate data memory
    s_ram data_mem (
        .clk(clk),
        .addr(mem_addr),
        .data_in(mem_data_out),
		  .inst(inst),
        //.read_en(mem_read),
        .write_en(mem_write),
        .data_out(mem_data_in)
    );

    // Instantiate ISA CPU
    isa cpu (
        .clk(clk),
        .rst(rst),
        .inst(inst),
        .mem_data_in(mem_data_in),
        .mem_addr(mem_addr),
        //.mem_read(mem_read),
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

    // Test procedure
    initial begin
        // $dumpfile("tb_processor.vcd"); // For GTKWave if desired
        // $dumpvars(0, tb_processor);

        rst = 0;
        #12;
        rst = 1;

        // Run for some clock cycles
        repeat (20) @(posedge clk);

        // Check outputs
        $display("R0 = %h", reg_out0);
        $display("R1 = %h", reg_out1);
        $display("R2 = %h", reg_out2);
        $display("R3 = %h", reg_out3);
        $display("R4 = %h", reg_out4);
        $display("R5 = %h", reg_out5);
        $display("R6 = %h", reg_out6);
        $display("R7 = %h", reg_out7);

        $finish;
    end

endmodule
