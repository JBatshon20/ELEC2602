module p_cunts (
	input clk,
	input rst,
	output reg [7:0] pc,
);
	
	   always @(posedge clk or posedge rst) begin
        if (reset) begin
            pc <= 8'b00000000;   // Start at address 0
        end else begin
            pc <= pc + 1;        // Increment each clock cycle
        end
    end

endmodule