module p_cunts (input clk, input rst, output reg [5:0] pc);
	
	always @(negedge clk or negedge rst) begin
		if (~rst) begin
            pc <= 6'd0;   // Start at address 0
        end else begin
            pc <= pc + 1;        // Increment each clock cycle
        end
    end

endmodule
