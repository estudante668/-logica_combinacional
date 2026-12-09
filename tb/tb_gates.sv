
`timescale 1ns/1ps
`default_nettype none

module tb_gates;

    // Sinais de entrada
    reg a, b;

    // Sinais de saida
    wire y_and;
    wire y_or;
    wire y_nand;
    wire y_xor;
    wire y_not;
    wire y_nor;
    wire y_xnor;

    // Variaveis de teste
    reg resultado;
    reg esperado;
    integer i;
    integer total;
    string porta;

    // Instancias dos circuitos
    and_gate g1(a, b, y_and);
    or_gate g2(a, b, y_or);
    nand_gate g3(a, b, y_nand);
    xor_gate g4(a, b, y_xor);
    not_gate g5(a, y_not);
    nor_gate g6(a, b, y_nor);
    xnor_gate g7(a, b, y_xnor);

    initial begin

        if (!$value$plusargs("porta=%s", porta))
            $fatal(1, "Informe +porta=AND, OR, NAND, XOR, NOT, NOR ou XNOR");

        $display("==============================");
        $display("TESTE DA PORTA %s", porta);
        $display("==============================");

        // NOT possui somente uma entrada
        total = (porta == "NOT") ? 2 : 4;

        $display("A B | Y | ESPERADO | STATUS");

        for (i = 0; i < total; i = i + 1) begin

            if (porta == "NOT") begin
                a = i[0];
                b = 0;
            end
            else begin
                {a, b} = i[1:0];
            end

            // Aguarda estabilizacao da simulacao
            #10;

            // Seleciona a porta e o resultado esperado
            case (porta)

                "AND": begin
                    resultado = y_and;
                    esperado = (i == 3);
                end

                "OR": begin
                    resultado = y_or;
                    esperado = (i != 0);
                end

                "NAND": begin
                    resultado = y_nand;
                    esperado = (i != 3);
                end

                "XOR": begin
                    resultado = y_xor;
                    esperado = (i == 1 || i == 2);
                end

                "NOT": begin
                    resultado = y_not;
                    esperado = (i == 0);
                end

                "NOR": begin
                    resultado = y_nor;
                    esperado = (i == 0);
                end

                "XNOR": begin
                    resultado = y_xnor;
                    esperado = (i == 0 || i == 3);
                end

                default:
                    $fatal(1, "Porta desconhecida");

            endcase

            // Verificacao automatica
            if (resultado !== esperado)
                $fatal(1, "FAIL: A=%b B=%b Y=%b Esperado=%b",
                       a, b, resultado, esperado);

            $display("%b %b | %b |    %b     | PASS",
                     a, b, resultado, esperado);

        end

        $display("==============================");
        $display("PASS: %0d testes aprovados", total);

        $finish;

    end

endmodule

`default_nettype wire

