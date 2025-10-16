`timescale 1ns/1ns

module PC (
    input clk,
    input [31:0] dir_sig,
    output reg [31:0] dir
);

    initial dir = 0;

    always @(posedge clk) begin
        dir <= dir_sig;
    end

endmodule
