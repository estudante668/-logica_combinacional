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

`default_nettype wire
