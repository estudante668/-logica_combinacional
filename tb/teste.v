`timescale 1ns/1ps
module teste;

    reg a, b;

    wire y_and;
    wire y_or;
    wire y_nand;
    wire y_xor;
    wire y_not;
    wire y_nor;
    wire y_xnor;

    and_gate  g1(a, b, y_and);
    or_gate   g2(a, b, y_or);
    nand_gate g3(a, b, y_nand);
    xor_gate  g4(a, b, y_xor);
    not_gate  g5(a, y_not);
    nor_gate  g6(a, b, y_nor);
    xnor_gate g7(a, b, y_xnor);

    initial begin

        $display("A B | AND OR NAND XOR NOT NOR XNOR");

        $monitor("%b %b |  %b   %b   %b    %b   %b   %b    %b",
                 a, b, y_and, y_or, y_nand,
                 y_xor, y_not, y_nor, y_xnor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;

    end

endmodule
