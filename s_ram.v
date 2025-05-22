module s_ram (
    input clk,                         // Clock signal
    input [5:0] addr,              	 	// 6-bit address (64 locations)
    input [15:0] data_in,               // Data input (for write)
	 //input [63:0] p_cunt,*					// Depend on what the program counter is, the ram should output a OP code to the "isa" as 'inst'
	 //output reg [15:0] Op,*						// OP output to isa (as inst)
    input read_en,                     // Read enable signal
    input write_en,                    // Write enable signal
    output reg [15:0] data_out          // Data output (for read)
);

    // Declare memory: 64 words of 16 bits each
    reg [15:0] memory [63:0];
	
	 /*initial begin*
	 //Used for hard coding the OP code inside memory at start up.
	 end*/
	 
   always @(posedge clk) begin
      if (write_en) begin
			memory[addr] <= data_in;				// Write to memory on clock edge
      end
		if (read_en) begin
			data_out <= memory[addr];       // Read from memory on clock edge
		end
	end
	
	/*always @(negedge clk) begin
		Op <= memory[p_cunt];*  				//This new line output OP code stored in memory to isa depend on p_cunt.
	end*/
	
endmodule
