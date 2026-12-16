`timescale 1ns/1ps

module tb_project02;

    // HALF ADDER
    reg ha_a, ha_b;
    wire ha_sum, ha_carry;

    p2_half_adder ha(
        ha_a, ha_b,
        ha_sum, ha_carry
    );

    // FULL ADDER
    reg fa_a, fa_b, fa_c;
    wire fa_sum, fa_carry;

    p2_full_adder fa(
        fa_a, fa_b, fa_c,
        fa_sum, fa_carry
    );

    // ADD16
    reg [15:0] a, b;
    wire [15:0] add_out;

    p2_add16 adder(a, b, add_out);

    // INC16
    wire [15:0] inc_out;

    p2_inc16 incrementer(a, inc_out);

    // ALU
    reg [15:0] x, y;
    reg [5:0] control;

    wire [15:0] alu_out;
    wire zr, ng;

    p2_alu alu(
        .x(x),
        .y(y),
        .zx(control[5]),
        .nx(control[4]),
        .zy(control[3]),
        .ny(control[2]),
        .f(control[1]),
        .no(control[0]),
        .out(alu_out),
        .zr(zr),
        .ng(ng)
    );

    integer i;
    integer tests = 0;

    reg [1:0] expected2;


    // ====================================
    // TESTE ADD16 E INC16
    // ====================================

    task check_add;
        input [15:0] va;
        input [15:0] vb;

        reg [15:0] expected_add;
        reg [15:0] expected_inc;

        begin

            a = va;
            b = vb;

            expected_add = va + vb;
            expected_inc = va + 16'd1;

            #1;

            if (add_out !== expected_add)
                $fatal(1, "ERRO ADD16");

            if (inc_out !== expected_inc)
                $fatal(1, "ERRO INC16");

            tests = tests + 2;

        end
    endtask


    // ====================================
    // TESTE ALU
    // ====================================

    task check_alu;

        input [5:0] cmd;
        input [15:0] expected;
        input string operation;

        begin

            control = cmd;

            #1;

            if (alu_out !== expected)
                $fatal(1, "ERRO ALU: %s", operation);

            if (zr !== (expected == 16'd0))
                $fatal(1, "ERRO ZR");

            if (ng !== expected[15])
                $fatal(1, "ERRO NG");

            $display(
                "%-8s | %b | %7d | %b | %b",
                operation,
                control,
                $signed(alu_out),
                zr,
                ng
            );

            tests = tests + 1;

        end

    endtask


    // ====================================
    // EXECUTAR TODOS OS TESTES
    // ====================================

    initial begin

        $display("========================");
        $display("PROJECT 02 - ARITHMETIC");
        $display("========================");


        // HALF ADDER

        $display("\nHALF ADDER");
        $display("A B | CARRY SUM");

        for (i = 0; i < 4; i = i + 1) begin

            {ha_a, ha_b} = i[1:0];

            expected2 = ((i >> 1) & 1)
                      + (i & 1);

            #1;

            if ({ha_carry, ha_sum} !== expected2)
                $fatal(1, "ERRO HALF ADDER");

            $display(
                "%b %b |   %b    %b",
                ha_a, ha_b,
                ha_carry, ha_sum
            );

            tests = tests + 1;

        end


        // FULL ADDER

        $display("\nFULL ADDER");
        $display("A B C | CARRY SUM");

        for (i = 0; i < 8; i = i + 1) begin

            {fa_a, fa_b, fa_c} = i[2:0];

            expected2 = ((i >> 2) & 1)
                      + ((i >> 1) & 1)
                      + (i & 1);

            #1;

            if ({fa_carry, fa_sum} !== expected2)
                $fatal(1, "ERRO FULL ADDER");

            $display(
                "%b %b %b |   %b    %b",
                fa_a, fa_b, fa_c,
                fa_carry, fa_sum
            );

            tests = tests + 1;

        end


        // ADD16 E INC16

        check_add(16'd0, 16'd0);
        check_add(16'd56, 16'd10);
        check_add(16'd100, 16'd200);
        check_add(16'hFFC8, 16'd10);
        check_add(16'hFFFF, 16'd1);
        check_add(16'h7FFF, 16'd1);
        check_add(16'h8000, 16'h8000);

        // 1000 pares adicionais
        for (i = 0; i < 1000; i = i + 1)
            check_add($random, $random);

        $display("\nPASS: ADD16");
        $display("PASS: INC16");


        // ALU - 18 OPERACOES

        x = 16'd56;
        y = 16'd10;

        $display("\nALU: X = 56, Y = 10");
        $display("OPERACAO | CTRL | OUT | ZR | NG");

        check_alu(6'b101010, 16'd0, "0");
        check_alu(6'b111111, 16'd1, "1");
        check_alu(6'b111010, 16'hFFFF, "-1");

        check_alu(6'b001100, 16'd56, "X");
        check_alu(6'b110000, 16'd10, "Y");

        check_alu(6'b001101, 16'hFFC7, "NOT X");
        check_alu(6'b110001, 16'hFFF5, "NOT Y");

        check_alu(6'b001111, 16'hFFC8, "-X");
        check_alu(6'b110011, 16'hFFF6, "-Y");

        check_alu(6'b011111, 16'd57, "X+1");
        check_alu(6'b110111, 16'd11, "Y+1");

        check_alu(6'b001110, 16'd55, "X-1");
        check_alu(6'b110010, 16'd9, "Y-1");

        check_alu(6'b000010, 16'd66, "X+Y");
        check_alu(6'b010011, 16'd46, "X-Y");
        check_alu(6'b000111, 16'hFFD2, "Y-X");

        check_alu(6'b000000, 16'd8, "X AND Y");
        check_alu(6'b010101, 16'd58, "X OR Y");

        $display("\n========================");
        $display("TOTAL: %0d TESTES", tests);
        $display("PASS: TODOS APROVADOS");
        $display("========================");

        $finish;

    end

endmodule
