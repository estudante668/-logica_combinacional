`timescale 1ns/1ps
`default_nettype none

// ========================================
// 1. HALF ADDER
// ========================================

module p2_half_adder(
    input wire a, b,
    output wire sum, carry
);

    assign sum = a ^ b;
    assign carry = a & b;

endmodule


// ========================================
// 2. FULL ADDER
// ========================================

module p2_full_adder(
    input wire a, b, c,
    output wire sum, carry
);

    wire s1, c1, c2;

    p2_half_adder h1(
        .a(a),
        .b(b),
        .sum(s1),
        .carry(c1)
    );

    p2_half_adder h2(
        .a(s1),
        .b(c),
        .sum(sum),
        .carry(c2)
    );

    assign carry = c1 | c2;

endmodule


// ========================================
// 3. ADD16 - SOMADOR DE 16 BITS
// ========================================

module p2_add16(
    input wire [15:0] a, b,
    output wire [15:0] out
);

    wire [16:0] carry;

    assign carry[0] = 1'b0;

    genvar i;

    generate
        for (i = 0; i < 16; i = i + 1) begin : adders

            p2_full_adder fa(
                .a(a[i]),
                .b(b[i]),
                .c(carry[i]),
                .sum(out[i]),
                .carry(carry[i+1])
            );

        end
    endgenerate

endmodule


// ========================================
// 4. INC16 - INCREMENTADOR
// ========================================

module p2_inc16(
    input wire [15:0] in,
    output wire [15:0] out
);

    p2_add16 adder(
        .a(in),
        .b(16'd1),
        .out(out)
    );

endmodule


// ========================================
// 5. ALU - ARITHMETIC LOGIC UNIT
// ========================================

module p2_alu(
    input wire [15:0] x, y,

    input wire zx, nx,
    input wire zy, ny,
    input wire f, no,

    output wire [15:0] out,
    output wire zr, ng
);

    wire [15:0] x_zero;
    wire [15:0] x_final;

    wire [15:0] y_zero;
    wire [15:0] y_final;

    wire [15:0] and_result;
    wire [15:0] add_result;
    wire [15:0] result;

    // Tratamento de X
    assign x_zero = zx ? 16'd0 : x;
    assign x_final = nx ? ~x_zero : x_zero;

    // Tratamento de Y
    assign y_zero = zy ? 16'd0 : y;
    assign y_final = ny ? ~y_zero : y_zero;

    // Operacao AND
    assign and_result = x_final & y_final;

    // Operacao ADD
    p2_add16 adder(
        .a(x_final),
        .b(y_final),
        .out(add_result)
    );

    // Multiplexador
    assign result = f ? add_result : and_result;

    // Inversao da saida
    assign out = no ? ~result : result;

    // Indicadores
    assign zr = (out == 16'd0);
    assign ng = out[15];

endmodule

`default_nettype wire
