`default_nettype none

// Porta AND
module and_gate(input wire a, b, output wire y);
    assign y = a & b;
endmodule

// Porta OR
module or_gate(input wire a, b, output wire y);
    assign y = a | b;
endmodule

// Porta NAND
module nand_gate(input wire a, b, output wire y);
    assign y = ~(a & b);
endmodule

// Porta XOR
module xor_gate(input wire a, b, output wire y);
    assign y = a ^ b;
endmodule

// Porta NOT
module not_gate(input wire a, output wire y);
    assign y = ~a;
endmodule

// Porta NOR
module nor_gate(input wire a, b, output wire y);
    assign y = ~(a | b);
endmodule

// Porta XNOR
module xnor_gate(input wire a, b, output wire y);
    assign y = ~(a ^ b);
endmodule

// Multiplexador 2:1
module mux_gate(input wire a, b, sel, output wire y);
    assign y = (~sel & a) | (sel & b);
endmodule

// Demultiplexador 1:2
module dmux_gate(input wire in, sel, output wire a, b);
    assign a = in & ~sel;
    assign b = in & sel;
endmodule

// Inversor de 16 bits
module not16_gate(input wire [15:0] a, output wire [15:0] y);
    assign y = ~a;
endmodule

// Porta AND de 16 bits
module and16_gate(input wire [15:0] a, b, output wire [15:0] y);
    assign y = a & b;
endmodule

// Porta OR de 16 bits
module or16_gate(input wire [15:0] a, b, output wire [15:0] y);
    assign y = a | b;
endmodule

// Multiplexador 2:1 de 16 bits
module mux16_gate(
    input wire [15:0] a, b,
    input wire sel,
    output wire [15:0] y
);
    assign y = sel ? b : a;
endmodule

// Porta OR de 8 entradas
module or8way_gate(input wire [7:0] a, output wire y);
    assign y = |a;
endmodule

// Multiplexador 4:1 de 16 bits
module mux4way16_gate(
    input wire [15:0] a, b, c, d,
    input wire [1:0] sel,
    output wire [15:0] y
);

    wire [15:0] ab, cd;

    mux16_gate m1(a, b, sel[0], ab);
    mux16_gate m2(c, d, sel[0], cd);
    mux16_gate m3(ab, cd, sel[1], y);

endmodule

// Multiplexador 8:1 de 16 bits
module mux8way16_gate(
    input wire [15:0] a, b, c, d, e, f, g, h,
    input wire [2:0] sel,
    output wire [15:0] y
);

    wire [15:0] abcd, efgh;

    mux4way16_gate m1(a, b, c, d, sel[1:0], abcd);
    mux4way16_gate m2(e, f, g, h, sel[1:0], efgh);

    mux16_gate m3(abcd, efgh, sel[2], y);

endmodule

// Demultiplexador 1:4
module dmux4way_gate(
    input wire in,
    input wire [1:0] sel,
    output wire a, b, c, d
);

    wire ab, cd;

    dmux_gate m1(in, sel[1], ab, cd);
    dmux_gate m2(ab, sel[0], a, b);
    dmux_gate m3(cd, sel[0], c, d);

endmodule

// Demultiplexador 1:8
module dmux8way_gate(
    input wire in,
    input wire [2:0] sel,
    output wire a, b, c, d, e, f, g, h
);

    wire abcd, efgh;

    dmux_gate m1(in, sel[2], abcd, efgh);

    dmux4way_gate m2(abcd, sel[1:0], a, b, c, d);
    dmux4way_gate m3(efgh, sel[1:0], e, f, g, h);

endmodule
`default_nettype wire
