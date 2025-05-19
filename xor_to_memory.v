module xor_to_memory (
    input clk,
    input reset,
    input [7:0] reg_a,           // First operand
    input [7:0] reg_b,           // Second operand
    input [5:0] store_address,   // Memory address to store result
    input trigger,               // Control signal to execute XOR + store
    output [7:0] ram_data_out    // For observation
);

    wire [7:0] xor_result;
    reg write_en;
    reg read_en;

    // Instantiate the XOR unit
    xor_unit xor1 (
        .a(reg_a),
        .b(reg_b),
        .result(xor_result)
    );

    // Instantiate RAM
    simple_ram ram (
        .clk(clk),
        .address(store_address),
        .data_in(xor_result),
        .read_en(read_en),
        .write_en(write_en),
        .data_out(ram_data_out)
    );

    // Control write signal
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            write_en <= 0;
            read_en <= 0;
        end else begin
            write_en <= trigger; // Write only on trigger
            read_en <= 0;
        end
    end

endmodule
