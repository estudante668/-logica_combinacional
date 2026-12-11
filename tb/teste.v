`timescale 1ns/1ps
`default_nettype none

module teste;

    // Entradas
    reg a, b, sel;

    // Saidas
    wire y_and;
    wire y_or;
    wire y_nand;
    wire y_xor;
    wire y_not;
    wire y_nor;
    wire y_xnor;
    wire y_mux;
    wire y_dmux_a;
    wire y_dmux_b;

    // Instancias dos circuitos
    and_gate  g1(a, b, y_and);
    or_gate   g2(a, b, y_or);
    nand_gate g3(a, b, y_nand);
    xor_gate  g4(a, b, y_xor);
    not_gate  g5(a, y_not);
    nor_gate  g6(a, b, y_nor);
    xnor_gate g7(a, b, y_xnor);
    mux_gate  g8(a, b, sel, y_mux);
    dmux_gate g9(a, sel, y_dmux_a, y_dmux_b);

    initial begin

        $display("A B SEL | AND OR NAND XOR NOT NOR XNOR MUX | DMUX_A DMUX_B");

        $monitor("%b %b  %b  |  %b   %b   %b    %b   %b   %b    %b    %b  |    %b      %b",
                 a, b, sel,
                 y_and, y_or, y_nand,
                 y_xor, y_not, y_nor,
                 y_xnor, y_mux,
                 y_dmux_a, y_dmux_b);

        // Testes com SEL = 0
        a = 0; b = 0; sel = 0; #10;
        a = 0; b = 1; sel = 0; #10;
        a = 1; b = 0; sel = 0; #10;
        a = 1; b = 1; sel = 0; #10;

        // Testes com SEL = 1
        a = 0; b = 0; sel = 1; #10;
        a = 0; b = 1; sel = 1; #10;
        a = 1; b = 0; sel = 1; #10;
        a = 1; b = 1; sel = 1; #10;

        $finish;

    end

endmodule

`default_nettype wire
