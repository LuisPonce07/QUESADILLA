`timescale 1ns/1ns

module Quesadilla_tb;

    reg clk;
    wire [31:0] pc_actual;
    wire [31:0] pc_siguiente;
    wire [31:0] instruccion;

    quesadilla uut (
        .clk(clk),
        .pc_actual(pc_actual),
        .pc_siguiente(pc_siguiente),
        .instruccion(instruccion)
    );

    initial begin
        $dumpfile("quesadilla.vcd");
        $dumpvars(0, Quesadilla_tb);

        clk = 0;

        #100
		clk = 1;
		#100
		clk = 0;
        #100
		clk = 1;
		#100
		clk = 0;
        #100
		clk = 1;
		#100
		clk = 0;
        #100
		clk = 1;
		#100
		clk = 0;
        #100
		clk = 1;
		#100
		clk = 0;

        #100
		$finish;
    end

endmodule
