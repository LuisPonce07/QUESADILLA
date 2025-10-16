`timescale 1ns/1ns

module memInstrucciones (
    input [31:0] addr,
    input clk,
    output reg [31:0] instruccion
);

    reg [7:0] rom [0:63]; 

    initial begin
      
        $readmemb("Datos.txt", rom);
    end

    always @(posedge clk) begin
        instruccion <= {rom[addr + 3], rom[addr + 2], rom[addr + 1], rom[addr]};
    end

endmodule
