/*
module result_to_memory (
    input clk,
    input rst,
    //input [7:0] reg_a,           // First operand
   // input [7:0] reg_b,           // Second operand
    input [5:0] store_address,   // Memory address to store result
 //   input trigger,               // Control signal to execute XOR + store
    output [7:0] ram_data_out    // For observation
);

    wire [7:0] result;
    reg write_en;
    reg read_en;

    // Instantiate RAM
    s_ram ram_result (
        .clk(clk),
        .address(store_address),
        .data_in(result),
        .read_en(read_en),
        .write_en(write_en),
        .data_out(ram_data_out)
    );

    // Control write signal
	always @(posedge clk or negedge rst) begin
	if (~rst) begin
            write_en <= 0;
            read_en <= 0;
        end else begin
            write_en <= trigger; // Write only on trigger
            read_en <= 0;
        end
    end

endmodule
*/