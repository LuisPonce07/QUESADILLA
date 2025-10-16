`timescale 1ns/1ns

module adder4 (
    input [31:0] in,
    output [31:0] out
);

    assign out = in + 4;

endmodule
