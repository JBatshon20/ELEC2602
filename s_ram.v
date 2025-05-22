module s_ram (
    input clk,                         // Clock signal
    input [5:0] addr,              	 	// 6-bit address (64 locations)
    input [15:0] data_in,               // Data input (for write)
    input read_en,                     // Read enable signal
    input write_en,                    // Write enable signal
    output reg [15:0] data_out          // Data output (for read)
);

    // Declare memory: 64 words of 8 bits each
    reg [15:0] memory [0:63];

    always @(posedge clk) begin
        if (write_en) begin
            memory[addr] <= data_in;        // Write to memory on clock edge
        end
        else if (read_en) begin
            data_out <= memory[addr];       // Read from memory on clock edge
        end
        else
        

endmodule
