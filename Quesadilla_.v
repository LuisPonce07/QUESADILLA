`timescale 1ns/1ns

module Quesadilla_(
    input clk_Q,
    output [31:0] InstQ
);

    wire [31:0] pc_actual;
    wire [31:0] pc_siguiente;

    PC pc_inst (
        .clk(clk_Q),
        .DirSig(pc_siguiente),
        .Dir(pc_actual)
    );

    Mem_Instruccioes rom_inst (
        .entrada(pc_actual),
        .clk(clk_Q),
        .salida(InstQ)
    );

    Adder sumador_inst (
        .op(pc_actual),
        .Resultado(pc_siguiente)
    );

endmodule
