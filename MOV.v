module mov_instruction(
    input clk,
    input [2:0] r_des,
	 input [2:0] r_in
    input [15:0] r_data,
    input mov_enable,
    output reg [15:0] r_out
);

    // Registers (8 x 16-bit)
    reg [15:0] registers [0:7];

    always @(posedge clk) begin
        if (mov_enable) begin
            registers[r_des] <= r_data;
        end
    end

    assign r_out = registers[r_des];

endmodule