module s_ram (
    input clk,                         // Clock signal
    input [5:0] addr,              	 	// 6-bit address (64 locations)
    input [15:0] data_in,               // Data input (for write)
	 input [15:0] inst,						// OP input from OP_mem
	 input write_en, 								// Write enable signal
    //output read_en,                     // Read enable signal (sent to conroller)
	 //output [2:0] reg_addr,   						//addr if register to store data into
    output reg [15:0] data_out          // Data output (for read)
	 //output [15:0] mem_value_ck			//memory checker for testing
);

    // Declare memory: 64 words of 16 bits each
    reg [15:0] memory [63:0];
	 
	 wire [2:0] opcode = inst[15:13];
    wire [2:0] dest = inst[12:10];
    wire [2:0] source = inst[9:7];	
    wire [5:0] rd_addr   = inst[6:1];
	 
   always @(negedge clk) begin
      if (write_en) begin
			memory[addr] <= data_in;				// Write to memory on clock edge
      end
	end
	always @(*) begin
		if (opcode == 3'b000) begin
			data_out <= memory[rd_addr];       // Read from memory on clock edge
		end else begin
			data_out <= 16'hxxxx;
		end
	end
endmodule
