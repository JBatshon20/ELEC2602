module load_instruction(
    input clk,
    input [2:0] r_in,
    input [5:0] mem_adr,
    input load_en,
    output reg [15:0] r_out
);

    // Registers (8 x 16-bit)
    reg [15:0] registers [0:7];

    always @(posedge clk) begin
        if (load_en) begin
            registers[r_in] <= {10'b0, mem_adr};
        end
    end

    assign r_out = registers[r_in];

endmodule
