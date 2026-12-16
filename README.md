# Digital Logic Engineering Lab

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Linux](https://img.shields.io/badge/Linux-openSUSE-73BA25)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)

Laboratório de arquitetura de computadores dedicado à implementação e simulação de circuitos digitais em Verilog e SystemVerilog, das portas lógicas à ALU de 16 bits.

## Circuitos desenvolvidos

### Project 01 — Lógica combinacional

| Módulo | Função |
|---|---|
| `and_gate` | AND |
| `or_gate` | OR |
| `nand_gate` | NAND |
| `xor_gate` | XOR |
| `not_gate` | NOT |
| `nor_gate` | NOR |
| `xnor_gate` | XNOR |
| `mux_gate` | Multiplexador 2:1 |
| `dmux_gate` | Demultiplexador 1:2 |
| `not16_gate` | NOT de 16 bits |
| `and16_gate` | AND de 16 bits |
| `or16_gate` | OR de 16 bits |
| `mux16_gate` | MUX de 16 bits |
| `or8way_gate` | Redução OR de 8 bits |
| `mux4way16_gate` | MUX de 4 palavras de 16 bits |
| `mux8way16_gate` | MUX de 8 palavras de 16 bits |
| `dmux4way_gate` | DMUX de 4 saídas |
| `dmux8way_gate` | DMUX de 8 saídas |

### Project 02 — Aritmética digital

| Módulo | Função |
|---|---|
| `p2_half_adder` | Soma de dois bits |
| `p2_full_adder` | Soma de três bits, incluindo carry de entrada |
| `p2_add16` | Somador Ripple Carry de 16 bits |
| `p2_inc16` | Incrementador de 16 bits |
| `p2_alu` | ALU de 16 bits com 18 operações especificadas |

Total: 18 módulos de lógica combinacional e 5 módulos de aritmética digital documentados. O código da ALU foi desenvolvido; sua execução local ainda não foi confirmada.

## Fundamentos estudados

- Álgebra booleana e tabelas-verdade.
- Barramentos, multiplexação e arquitetura hierárquica.
- Representação binária, complemento de dois, carry e overflow.
- Somadores, incrementadores e operações da ALU.
- Testbenches, paralelismo, latência e caminhos críticos.

## Estrutura principal

```text
digital-logic-lab/
├── rtl/
│   ├── gates.v
│   └── project02.v
├── tb/
│   ├── teste.v
│   ├── tb_gates.sv
│   └── tb_project02.sv
├── docs/
├── build/
├── Makefile
├── .gitignore
└── README.md
```

## Compilação e testes

Ambiente: openSUSE, Vim, Icarus Verilog, GNU Make e Git.

```bash
make list       # Listar testes disponíveis
make teste      # Testar lógica combinacional
make project02  # Testar somadores, incrementador e ALU
make test       # Executar todos os testbenches
```

As sete portas elementares já foram verificadas no terminal. O testbench do Project 02 prevê 2.044 verificações, cuja aprovação ainda precisa ser confirmada. A simulação funcional não comprova temporização física ou desempenho em FPGA.

## Roadmap

- [x] Portas lógicas elementares.
- [x] MUX, DMUX e barramentos de 16 bits.
- [x] HalfAdder e FullAdder.
- [x] Ripple Carry Adder de 16 bits.
- [x] Incrementador de 16 bits.
- [x] Desenvolvimento do código da ALU de 16 bits.
- [x] Desenvolvimento do Makefile e do testbench do Project 02.
- [ ] Confirmação dos testes automatizados no openSUSE.
- [ ] Flip-flops, registradores, RAM e Program Counter em Verilog.
- [ ] CPU de 16 bits, síntese em FPGA e análise de desempenho.
- [ ] Aquisição e processamento de dados industriais.

## Referências

- [Nand2Tetris — Projects 01 e 02](https://www.nand2tetris.org/)
- *Digital Design and Computer Architecture* — Harris & Harris.
- *The Elements of Computing Systems* — Nisan & Schocken.
- [Icarus Verilog](https://steveicarus.github.io/iverilog/)
- [GNU Make](https://www.gnu.org/software/make/manual/)

**Autor:** Fabricio — Ciência da Computação e Engenharia de Hardware.

