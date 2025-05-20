module mov_instruction(
    input clk,
    input [2:0] r_dest,
    input [2:0] r_source
    input [15:0] data_in,
    input mov_en,
    output reg [15:0] data_out
);

    // Registers (8 x 16-bit)
    reg [15:0] registers [0:7];

    always @(posedge clk) begin
        if (mov_en) begin
            registers[r_dest] <= data_in;
        end
    end

    assign data_out = registers[r_dest];

endmodule
