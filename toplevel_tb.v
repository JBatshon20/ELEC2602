`timescale 1ns/1ps
module toplevel_tb;
  reg         clk;
  reg         rst;      // now active‐high
  reg  [2:0]  sel;
  wire [15:0] val;

  // DUT
  toplevel uut (
    .clk(clk),
    .rst(rst),
    .sel(sel),	
    .val(val)
  );

  // 100 MHz clock
  initial clk = 1;
  always #5 clk = ~clk;

  // dump all signals, and print time/sel/val
  initial begin
    $dumpfile("toplevel_tb.vcd");
    $dumpvars(0, toplevel_tb);
    $monitor("TIME=%0t  rst=%b  sel=%0d  val=0x%h", $time, rst, sel, val);
  end

  initial begin	
    // apply reset
    rst = 0; sel = 3'd0;
    #20;
    rst = 1;        // release
    #10;

    // cycle through 0…7
    repeat (8) begin
      sel = sel + 1;
      #10;
    end

    #50;
    $finish;
  end
endmodule
