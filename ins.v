module ins (
    input  [3:0] SW,      // SW[3:0]: SW[0]=reset, SW[3:1]=sel
    input  [1:0] KEY,    // KEY[0]: manual clock
    output [6:0] HEX0,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [6:0] HEX3,
	 output [9:0] LEDR
);
    wire clk = ~KEY[0];         // KEY is active-low, use as clock
    wire rst = SW[0];         // Reset from switch
    wire [2:0] sel = SW[3:1]; // Register selector

    wire [15:0] val;          // Value of selected register
	 wire [5:0] pc;
    // Instantiate core toplevel
    toplevel core (
        .clk(clk),
        .rst(rst),
        .sel(sel),
        .val(val),
		  .pc(pc)
    );
	 assign LEDR[5:0] = pc;

    // 7-segment display for output
    wire [6:0] seg0, seg1, seg2, seg3;

    hex_decoder isp (
        .in(val),
        .seg0(HEX0),
        .seg1(HEX1),
        .seg2(HEX2),
        .seg3(HEX3)
    );

endmodule
