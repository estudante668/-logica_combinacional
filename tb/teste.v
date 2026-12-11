`timescale 1ns/1ps
`default_nettype none

module teste;

    // Entradas de 1 bit
    reg a, b, sel;

    // Saidas das portas elementares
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

    // Barramentos de 16 bits
    reg [15:0] a16, b16;

    wire [15:0] y_not16;
    wire [15:0] y_and16;
    wire [15:0] y_or16;
    wire [15:0] y_mux16;

    // OR de 8 entradas
    reg [7:0] bits8;
    wire y_or8;

    // Multiplexadores de multiplas entradas
    reg [2:0] sel_multi;

    wire [15:0] y_mux4;
    wire [15:0] y_mux8;

    // Demultiplexadores de multiplas saidas
    reg in_multi;

    wire [3:0] y_dmux4;
    wire [7:0] y_dmux8;

    integer i, j;

    // ----------------------------------------
    // CIRCUITOS ELEMENTARES
    // ----------------------------------------

    and_gate  g1(a, b, y_and);
    or_gate   g2(a, b, y_or);
    nand_gate g3(a, b, y_nand);
    xor_gate  g4(a, b, y_xor);
    not_gate  g5(a, y_not);
    nor_gate  g6(a, b, y_nor);
    xnor_gate g7(a, b, y_xnor);
    mux_gate  g8(a, b, sel, y_mux);
    dmux_gate g9(a, sel, y_dmux_a, y_dmux_b);

    // ----------------------------------------
    // CIRCUITOS DE 16 BITS
    // ----------------------------------------

    not16_gate g10(a16, y_not16);
    and16_gate g11(a16, b16, y_and16);
    or16_gate  g12(a16, b16, y_or16);
    mux16_gate g13(a16, b16, sel, y_mux16);

    // OR de 8 entradas
    or8way_gate g14(bits8, y_or8);

    // ----------------------------------------
    // MULTIPLEXADORES MULTIWAY
    // ----------------------------------------

    mux4way16_gate g15(
        16'h1000,
        16'h1001,
        16'h1002,
        16'h1003,
        sel_multi[1:0],
        y_mux4
    );

    mux8way16_gate g16(
        16'h1000,
        16'h1001,
        16'h1002,
        16'h1003,
        16'h1004,
        16'h1005,
        16'h1006,
        16'h1007,
        sel_multi,
        y_mux8
    );

    // ----------------------------------------
    // DEMULTIPLEXADORES MULTIWAY
    // ----------------------------------------

    dmux4way_gate g17(
        in_multi,
        sel_multi[1:0],
        y_dmux4[0],
        y_dmux4[1],
        y_dmux4[2],
        y_dmux4[3]
    );

    dmux8way_gate g18(
        in_multi,
        sel_multi,
        y_dmux8[0],
        y_dmux8[1],
        y_dmux8[2],
        y_dmux8[3],
        y_dmux8[4],
        y_dmux8[5],
        y_dmux8[6],
        y_dmux8[7]
    );

    // ----------------------------------------
    // EXECUCAO DOS TESTES
    // ----------------------------------------

    initial begin

        a = 0;
        b = 0;
        sel = 0;

        a16 = 0;
        b16 = 0;
        bits8 = 0;
        sel_multi = 0;
        in_multi = 0;

        // ------------------------------------
        // TESTE 1 - PORTAS ELEMENTARES
        // ------------------------------------

        $display("");
        $display("TESTE 1 - PORTAS ELEMENTARES");
        $display("A B SEL | AND OR NAND XOR NOT NOR XNOR MUX | DA DB");

        for (i = 0; i < 8; i = i + 1) begin

            {sel, a, b} = i[2:0];
            #10;

            $display(
                "%b %b  %b  |  %b   %b   %b    %b   %b   %b    %b    %b  | %b  %b",
                a, b, sel,
                y_and, y_or, y_nand,
                y_xor, y_not, y_nor,
                y_xnor, y_mux,
                y_dmux_a, y_dmux_b
            );

        end

        // ------------------------------------
        // TESTE 2 - CIRCUITOS DE 16 BITS
        // ------------------------------------

        $display("");
        $display("TESTE 2 - CIRCUITOS DE 16 BITS");

        a16 = 16'hAAAA;
        b16 = 16'hCCCC;
        sel = 0;

        #10;

        $display("A     = %b", a16);
        $display("B     = %b", b16);
        $display("NOT16 = %b", y_not16);
        $display("AND16 = %b", y_and16);
        $display("OR16  = %b", y_or16);

        if (y_not16 !== 16'h5555)
            $fatal(1, "FAIL: NOT16");

        if (y_and16 !== 16'h8888)
            $fatal(1, "FAIL: AND16");

        if (y_or16 !== 16'hEEEE)
            $fatal(1, "FAIL: OR16");

        if (y_mux16 !== 16'hAAAA)
            $fatal(1, "FAIL: MUX16 SEL=0");

        $display("MUX16 SEL=0 = %b", y_mux16);

        sel = 1;
        #10;

        if (y_mux16 !== 16'hCCCC)
            $fatal(1, "FAIL: MUX16 SEL=1");

        $display("MUX16 SEL=1 = %b", y_mux16);

        // Valores extremos
        a16 = 16'h0000;
        b16 = 16'hFFFF;
        #10;

        if (y_not16 !== 16'hFFFF ||
            y_and16 !== 16'h0000 ||
            y_or16  !== 16'hFFFF ||
            y_mux16 !== 16'hFFFF)
            $fatal(1, "FAIL: Barramentos 0 e FFFF");

        a16 = 16'hFFFF;
        b16 = 16'h0000;
        sel = 0;
        #10;

        if (y_not16 !== 16'h0000 ||
            y_and16 !== 16'h0000 ||
            y_or16  !== 16'hFFFF ||
            y_mux16 !== 16'hFFFF)
            $fatal(1, "FAIL: Barramentos FFFF e 0");

        $display("PASS: Circuitos de 16 bits");

        // ------------------------------------
        // TESTE 3 - OR8WAY
        // ------------------------------------

        $display("");
        $display("TESTE 3 - OR8WAY");

        for (i = 0; i < 256; i = i + 1) begin

            bits8 = i[7:0];
            #10;

            if (y_or8 !== (i != 0))
                $fatal(1, "FAIL: OR8WAY entrada=%b", bits8);

            if (i == 0 || i == 1 ||
                i == 128 || i == 255)

                $display("IN=%b | OUT=%b", bits8, y_or8);

        end

        $display("PASS: 256 combinacoes OR8WAY");

        // ------------------------------------
        // TESTE 4 - MUX4WAY16
        // ------------------------------------

        $display("");
        $display("TESTE 4 - MUX4WAY16");

        for (i = 0; i < 4; i = i + 1) begin

            sel_multi = i[2:0];
            #10;

            if (y_mux4 !== (16'h1000 + i))
                $fatal(1, "FAIL: MUX4WAY16");

            $display(
                "SEL=%b | OUT=%h | PASS",
                sel_multi[1:0], y_mux4
            );

        end

        // ------------------------------------
        // TESTE 5 - MUX8WAY16
        // ------------------------------------

        $display("");
        $display("TESTE 5 - MUX8WAY16");

        for (i = 0; i < 8; i = i + 1) begin

            sel_multi = i[2:0];
            #10;

            if (y_mux8 !== (16'h1000 + i))
                $fatal(1, "FAIL: MUX8WAY16");

            $display(
                "SEL=%b | OUT=%h | PASS",
                sel_multi, y_mux8
            );

        end

        // ------------------------------------
        // TESTE 6 - DMUX4WAY
        // ------------------------------------

        $display("");
        $display("TESTE 6 - DMUX4WAY");

        for (j = 0; j < 2; j = j + 1) begin

            in_multi = j[0];

            for (i = 0; i < 4; i = i + 1) begin

                sel_multi = i[2:0];
                #10;

                if (y_dmux4 !==
                    (in_multi ? (4'b0001 << i) : 4'b0000))
                    $fatal(1, "FAIL: DMUX4WAY");

                $display(
                    "IN=%b SEL=%b | OUT=%b | PASS",
                    in_multi, sel_multi[1:0], y_dmux4
                );

            end
        end

        // ------------------------------------
        // TESTE 7 - DMUX8WAY
        // ------------------------------------

        $display("");
        $display("TESTE 7 - DMUX8WAY");

        for (j = 0; j < 2; j = j + 1) begin

            in_multi = j[0];

            for (i = 0; i < 8; i = i + 1) begin

                sel_multi = i[2:0];
                #10;

                if (y_dmux8 !==
                    (in_multi ? (8'b00000001 << i) : 8'b00000000))
                    $fatal(1, "FAIL: DMUX8WAY");

                $display(
                    "IN=%b SEL=%b | OUT=%b | PASS",
                    in_multi, sel_multi, y_dmux8
                );

            end
        end

        $display("");
        $display("====================================");
        $display("PASS: Todas as verificacoes automaticas");
        $display("18 circuitos simulados");
        $display("====================================");

        $finish;

    end

endmodule

`default_nettype wire
