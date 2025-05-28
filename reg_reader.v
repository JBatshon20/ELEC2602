//Constantly display value of selected register*
module reg_reader (
    input  [15:0] reg0,
    input  [15:0] reg1,
    input  [15:0] reg2,
    input  [15:0] reg3,
    input  [15:0] reg4,
    input  [15:0] reg5,
    input  [15:0] reg6,
    input  [15:0] reg7,
    input  [2:0]  sel,        // which register to read (0–7)
    output reg [15:0] value   // the selected register’s contents
);

    always @(*) begin
        case (sel)
            3'd0: value = reg0;
            3'd1: value = reg1;
            3'd2: value = reg2;
            3'd3: value = reg3;
            3'd4: value = reg4;
            3'd5: value = reg5;
            3'd6: value = reg6;
            3'd7: value = reg7;
            default: value = 16'hXXXX;  // shouldn’t happen
        endcase
    end

endmodule 