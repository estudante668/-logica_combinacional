# Digital Logic Engineering Lab

![Verilog HDL](https://img.shields.io/badge/HDL-Verilog-blue)
![Linux](https://img.shields.io/badge/Linux-openSUSE-73BA25)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)
![Hardware](https://img.shields.io/badge/Hardware-Digital%20Logic-purple)

## Sobre o projeto

Laboratório de engenharia computacional dedicado ao projeto, implementação, simulação e verificação de circuitos digitais utilizando Verilog HDL.

O projeto explora os fundamentos da ciência da computação, arquitetura de computadores, álgebra booleana, lógica combinacional, lógica sequencial, paralelismo e engenharia de desempenho.

O desenvolvimento é realizado no openSUSE Linux, utilizando Vim, Icarus Verilog e Git.

## Objetivos

- Projetar circuitos digitais a partir de especificações matemáticas.
- Implementar componentes utilizando Verilog HDL.
- Desenvolver arquiteturas modulares e reutilizáveis.
- Realizar testes e verificações funcionais.
- Compreender operações binárias e barramentos de dados.
- Estudar paralelismo, latência e throughput.
- Analisar caminhos críticos e temporização.
- Construir progressivamente um processador educacional.

## Arquitetura do projeto

```text
digital-logic-lab/
├── rtl/
│   └── gates.v
├── tb/
│   ├── teste.v
│   └── tb_gates.sv
├── docs/
├── build/
├── .gitignore
└── README.md
```

| Diretório | Responsabilidade |
|---|---|
| rtl/ | Implementação dos circuitos digitais |
| tb/ | Testbenches e verificação funcional |
| docs/ | Documentação técnica |
| build/ | Arquivos gerados durante a compilação |

## Circuitos implementados

| Módulo | Operação | Entradas | Saídas |
|---|---|---:|---:|
| and_gate | AND | 2 | 1 |
| or_gate | OR | 2 | 1 |
| nand_gate | NAND | 2 | 1 |
| xor_gate | XOR | 2 | 1 |
| not_gate | NOT | 1 | 1 |
| nor_gate | NOR | 2 | 1 |
| xnor_gate | XNOR | 2 | 1 |
| mux_gate | Multiplexador 2:1 | 3 | 1 |
| dmux_gate | Demultiplexador 1:2 | 2 | 2 |
## Implementação em Verilog HDL

### Porta AND

```verilog
module and_gate(input wire a, b, output wire y);
    assign y = a & b;
endmodule
```

### Porta NAND

```verilog
module nand_gate(input wire a, b, output wire y);
    assign y = ~(a & b);
endmodule
```

### Porta XOR

```verilog
module xor_gate(input wire a, b, output wire y);
    assign y = a ^ b;
endmodule
```

### Multiplexador 2:1

```verilog
module mux_gate(input wire a, b, sel, output wire y);
    assign y = (~sel & a) | (sel & b);
endmodule
```

O multiplexador seleciona uma entre duas entradas de dados utilizando um sinal de controle.

```text
A ────────┐
          │
B ────────┤ MUX ───── Y
          │
SEL ──────┘
```

| SEL | Saída |
|---|---|
| 0 | A |
| 1 | B |

O circuito representa a composição lógica de uma porta NOT, duas portas AND e uma porta OR.
### Demultiplexador 1:2

```verilog
module dmux_gate(input wire in, sel, output wire a, b);
    assign a = in & ~sel;
    assign b = in & sel;
endmodule
```

O demultiplexador direciona uma entrada de dados
para uma entre duas saídas.

| IN | SEL | A | B |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |
## Tecnologias utilizadas

- Verilog HDL
- SystemVerilog
- Icarus Verilog
- VVP
- openSUSE Linux
- Vim
- Git
- GitHub

## Instalação das dependências

```bash
sudo zypper install vim git iverilog
```

A instalação depende da disponibilidade dos pacotes nos repositórios configurados.

## Compilação e execução

Execute os comandos na raiz do projeto.

```bash
mkdir -p build

iverilog -Wall -s teste \
    -o build/teste \
    rtl/gates.v tb/teste.v

vvp build/teste
```

## Processo de verificação

```text
Codigo HDL
    |
    v
Testbench
    |
    v
Icarus Verilog
    |
    v
Modelo compilado
    |
    v
VVP - Simulacao
    |
    v
Verificacao funcional
```

O projeto separa a implementação do hardware de sua verificação, permitindo desenvolver testes independentes e reproduzíveis.

## Resultados esperados do testbench integrado

```text
A B SEL | AND OR NAND XOR NOT NOR XNOR MUX
-----------------------------------------
0 0  0  |  0   0   1    0   1   1    1    0
0 1  0  |  0   1   1    1   1   0    0    0
1 0  0  |  0   1   1    1   0   0    0    1
1 1  0  |  1   1   0    0   0   0    1    1
0 0  1  |  0   0   1    0   1   1    1    0
0 1  1  |  0   1   1    1   1   0    0    1
1 0  1  |  0   1   1    1   0   0    0    0
1 1  1  |  1   1   0    0   0   0    1    1
```

## Indicadores de verificação

| Indicador | Quantidade |
|---|---:|
| Circuitos implementados | 8 |
| Combinações do testbench integrado | 8 |
| Resultados previstos | 64 |
| Combinações funcionais distintas | 34 |
| Portas anteriormente verificadas | 7 |

As sete portas lógicas elementares já foram verificadas no terminal Linux. A verificação integrada com o multiplexador deverá ser confirmada mediante a execução do testbench atualizado.

A simulação funcional ainda não representa uma validação física de temporização ou síntese em FPGA.

## Fundamentos de ciência da computação

| Conhecimento | Aplicação |
|---|---|
| Álgebra booleana | Operações e decisões lógicas |
| Lógica combinacional | Circuitos digitais |
| Lógica sequencial | Armazenamento de estados |
| Multiplexação | Seleção de dados |
| Modularidade | Composição de sistemas |
| Paralelismo espacial | Processamento simultâneo |
| Paralelismo temporal | Pipeline |
| Temporização | Frequência máxima de operação |
| Latência | Tempo de processamento |
| Throughput | Capacidade de processamento |

## Aplicações profissionais

| Área | Aplicação |
|---|---|
| Computer Architecture | CPU, ALU, registradores e memória |
| Hardware Engineering | FPGA e circuitos digitais |
| System Design | Modularidade e composição hierárquica |
| Network Engineering | Operações binárias e endereçamento |
| Cybersecurity | Operações lógicas e manipulação de bits |
| Quality Assurance | Testes e validação funcional |
| Performance Engineering | Caminhos críticos, latência e throughput |
| Embedded Systems | Controle de dispositivos e registradores |

## Roadmap de desenvolvimento

### Fase 1 — Lógica combinacional

- [x] AND
- [x] OR
- [x] NAND
- [x] XOR
- [x] NOT
- [x] NOR
- [x] XNOR
- [x] MUX 2:1 — implementação
- [ ] MUX 2:1 — confirmação dos testes
- [x] DMUX
- [ ] Not16
- [ ] And16
- [ ] Or16
- [ ] Mux16
- [ ] Or8Way
- [ ] Mux4Way16
- [ ] Mux8Way16
- [ ] DMux4Way
- [ ] DMux8Way
- [ ] Decodificadores

### Fase 2 — Aritmética digital

- [ ] Half Adder
- [ ] Full Adder
- [ ] Somador de 8 bits
- [ ] Somador de 16 bits
- [ ] Subtrator
- [ ] Incrementador
- [ ] ALU

### Fase 3 — Lógica sequencial

- [ ] SR Latch
- [ ] D Latch
- [ ] D Flip-Flop
- [ ] Registradores
- [ ] Contadores
- [ ] Máquinas de estados finitos
- [ ] Memória RAM
- [ ] Program Counter

### Fase 4 — Engenharia de desempenho

- [ ] Análise de atrasos de propagação
- [ ] Caminho crítico
- [ ] Setup time e hold time
- [ ] Frequência máxima de operação
- [ ] Paralelismo espacial
- [ ] Paralelismo temporal
- [ ] Pipeline
- [ ] Análise de latência e throughput
- [ ] Comparação de arquiteturas

### Fase 5 — Arquitetura de computadores

- [ ] Datapath
- [ ] Unidade de controle
- [ ] Banco de registradores
- [ ] Memória de instruções
- [ ] Linguagem de máquina
- [ ] Processador educacional
- [ ] Síntese de hardware
- [ ] Implementação em FPGA

## Referências bibliográficas

- David Money Harris e Sarah L. Harris — Digital Design and Computer Architecture, 2ª edição.
- Noam Nisan e Shimon Schocken — The Elements of Computing Systems, 2ª edição.
- David A. Patterson e John L. Hennessy — Computer Organization and Design.

## Referências técnicas

- [Icarus Verilog](https://steveicarus.github.io/iverilog/)
- [MIT — Computation Structures](https://computationstructures.org/)
- [Nand to Tetris](https://www.nand2tetris.org/)
- [Yosys Open SYnthesis Suite](https://yosyshq.net/yosys/)
- [openSUSE](https://www.opensuse.org/)

## Autor

Fabricio

Projeto independente de formação e desenvolvimento de competências em ciência da computação, arquitetura de computadores, engenharia de hardware, engenharia de desempenho e System Design.
