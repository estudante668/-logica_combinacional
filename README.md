# Digital Logic Engineering Lab

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![SystemVerilog](https://img.shields.io/badge/HDL-SystemVerilog-blue)
![Linux](https://img.shields.io/badge/Linux-openSUSE-73BA25)
![Hardware](https://img.shields.io/badge/Hardware-Digital%20Logic-purple)
![Architecture](https://img.shields.io/badge/Architecture-16%20bits-red)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)

## 1. Sobre o projeto

Laboratório independente de engenharia computacional dedicado ao
projeto, implementação, simulação e verificação funcional de
circuitos digitais utilizando Verilog HDL e SystemVerilog.

O projeto tem como objetivo desenvolver progressivamente os
componentes fundamentais de um computador educacional de 16 bits,
partindo das portas lógicas elementares até a construção de uma
unidade central de processamento (CPU).

O desenvolvimento é realizado no openSUSE Linux, utilizando Vim,
Icarus Verilog, Git e GitHub.

## 2. Objetivos

- Estudar os fundamentos da ciência da computação.
- Implementar circuitos digitais combinacionais e sequenciais.
- Aplicar conceitos de álgebra booleana.
- Desenvolver arquiteturas modulares e hierárquicas.
- Implementar operações sobre barramentos de 16 bits.
- Desenvolver multiplexadores e demultiplexadores.
- Implementar unidades aritméticas e lógicas.
- Desenvolver testes automatizados de hardware.
- Estudar latência, throughput e paralelismo.
- Analisar caminhos críticos e temporização.
- Estudar síntese e implementação de hardware.
- Construir um processador educacional de 16 bits.

## 3. Arquitetura do projeto

```text
digital-logic-lab/
├── rtl/
│   └── gates.v
├── tb/
│   ├── teste.v
│   └── tb_gates.sv
├── build/
├── docs/
├── .gitignore
└── README.md
```

| Diretório/Arquivo | Responsabilidade |
|---|---|
| rtl/ | Implementação dos circuitos digitais |
| gates.v | Módulos combinacionais em Verilog HDL |
| tb/ | Testbenches e verificação funcional |
| teste.v | Testbench integrado dos circuitos |
| tb_gates.sv | Testes individuais das portas elementares |
| build/ | Arquivos gerados durante a compilação |
| docs/ | Documentação técnica |
| .gitignore | Controle dos arquivos não versionados |
| README.md | Documentação geral do projeto |

O diretório build/ contém arquivos gerados localmente e não
precisa ser versionado no GitHub.

## 4. Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Verilog HDL | Descrição de hardware |
| SystemVerilog | Verificação funcional |
| Icarus Verilog | Compilação e elaboração |
| VVP | Execução das simulações |
| openSUSE Linux | Ambiente de desenvolvimento |
| Vim | Edição de código |
| Git | Controle de versões |
| GitHub | Repositório e documentação |

## 5. Circuitos digitais implementados

O laboratório contempla 18 módulos combinacionais.

| Nº | Módulo | Operação | Entrada (bits) | Saída (bits) |
|---:|---|---|---:|---:|
| 01 | and_gate | AND | 2 | 1 |
| 02 | or_gate | OR | 2 | 1 |
| 03 | nand_gate | NAND | 2 | 1 |
| 04 | xor_gate | XOR | 2 | 1 |
| 05 | not_gate | NOT | 1 | 1 |
| 06 | nor_gate | NOR | 2 | 1 |
| 07 | xnor_gate | XNOR | 2 | 1 |
| 08 | mux_gate | MUX 2:1 | 3 | 1 |
| 09 | dmux_gate | DMUX 1:2 | 2 | 2 |
| 10 | not16_gate | NOT16 | 16 | 16 |
| 11 | and16_gate | AND16 | 32 | 16 |
| 12 | or16_gate | OR16 | 32 | 16 |
| 13 | mux16_gate | MUX16 | 33 | 16 |
| 14 | or8way_gate | OR8Way | 8 | 1 |
| 15 | mux4way16_gate | MUX4Way16 | 66 | 16 |
| 16 | mux8way16_gate | MUX8Way16 | 131 | 16 |
| 17 | dmux4way_gate | DMUX4Way | 3 | 4 |
| 18 | dmux8way_gate | DMUX8Way | 4 | 8 |

As quantidades de bits de entrada incluem os sinais de seleção.

## 6. Portas lógicas elementares

### AND

```verilog
module and_gate(input wire a, b, output wire y);
    assign y = a & b;
endmodule
```

### OR

```verilog
module or_gate(input wire a, b, output wire y);
    assign y = a | b;
endmodule
```

### NAND

```verilog
module nand_gate(input wire a, b, output wire y);
    assign y = ~(a & b);
endmodule
```

### XOR

```verilog
module xor_gate(input wire a, b, output wire y);
    assign y = a ^ b;
endmodule
```

### NOT

```verilog
module not_gate(input wire a, output wire y);
    assign y = ~a;
endmodule
```

### NOR

```verilog
module nor_gate(input wire a, b, output wire y);
    assign y = ~(a | b);
endmodule
```

### XNOR

```verilog
module xnor_gate(input wire a, b, output wire y);
    assign y = ~(a ^ b);
endmodule
```

### Tabela-verdade

| A | B | AND | OR | NAND | XOR | NOT A | NOR | XNOR |
|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 1 |

## 7. Multiplexador e demultiplexador

### MUX 2:1

Seleciona uma entre duas entradas de dados.

```verilog
module mux_gate(input wire a, b, sel, output wire y);
    assign y = (~sel & a) | (sel & b);
endmodule
```

```text
A --------+
          |
B --------+ MUX ------ Y
          |
SEL ------+
```

| SEL | Saída |
|---|---|
| 0 | A |
| 1 | B |

### DMUX 1:2

Direciona uma entrada de dados para uma entre duas saídas.

```verilog
module dmux_gate(input wire in, sel, output wire a, b);
    assign a = in & ~sel;
    assign b = in & sel;
endmodule
```

```text
                 +----- A
IN ---- DMUX ----+
         |       +----- B
        SEL
```

| IN | SEL | A | B |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## 8. Circuitos de 16 bits

Os barramentos permitem realizar operações sobre múltiplos
bits simultaneamente.

A declaração `[15:0]` representa um barramento de 16 bits.

### NOT16

```verilog
module not16_gate(
    input wire [15:0] a,
    output wire [15:0] y
);
    assign y = ~a;
endmodule
```

### AND16

```verilog
module and16_gate(
    input wire [15:0] a, b,
    output wire [15:0] y
);
    assign y = a & b;
endmodule
```

### OR16

```verilog
module or16_gate(
    input wire [15:0] a, b,
    output wire [15:0] y
);
    assign y = a | b;
endmodule
```

### MUX16

```verilog
module mux16_gate(
    input wire [15:0] a, b,
    input wire sel,
    output wire [15:0] y
);
    assign y = sel ? b : a;
endmodule
```

### Exemplos de operações binárias

```text
A     = 1010101010101010
B     = 1100110011001100

NOT16 = 0101010101010101
AND16 = 1000100010001000
OR16  = 1110111011101110
```

| Operação | Resultado hexadecimal |
|---|---|
| A | AAAA |
| B | CCCC |
| NOT16 A | 5555 |
| AND16 | 8888 |
| OR16 | EEEE |
| MUX16 SEL=0 | AAAA |
| MUX16 SEL=1 | CCCC |

## 9. OR8Way

Circuito de redução lógica com oito entradas e uma saída.

```verilog
module or8way_gate(
    input wire [7:0] a,
    output wire y
);
    assign y = |a;
endmodule
```

O operador de redução OR produz uma saída igual a 1
quando pelo menos um dos oito bits de entrada é igual a 1.

| Entrada | Saída |
|---|---|
| 00000000 | 0 |
| 00000001 | 1 |
| 10000000 | 1 |
| 11111111 | 1 |

## 10. Multiplexadores hierárquicos

### MUX4Way16

Seleciona um entre quatro barramentos de 16 bits.

```verilog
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
```

| SEL | Saída |
|---|---|
| 00 | A |
| 01 | B |
| 10 | C |
| 11 | D |

### MUX8Way16

Seleciona um entre oito barramentos de 16 bits.

```verilog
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
```

### Arquitetura hierárquica

```text
A ---+
B ---+
C ---+ MUX4Way16 ---- ABCD ----+
D ---+                        |
                              +--- MUX16 --- Y
E ---+                        |
F ---+                        |
G ---+ MUX4Way16 ---- EFGH ----+
H ---+
```

| SEL | Saída |
|---|---|
| 000 | A |
| 001 | B |
| 010 | C |
| 011 | D |
| 100 | E |
| 101 | F |
| 110 | G |
| 111 | H |

## 11. Demultiplexadores hierárquicos

### DMUX4Way

```verilog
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
```

### DMUX8Way

```verilog
module dmux8way_gate(
    input wire in,
    input wire [2:0] sel,
    output wire a, b, c, d, e, f, g, h
);

    wire abcd, efgh;

    dmux_gate m1(in, sel[2], abcd, efgh);

    dmux4way_gate m2(
        abcd, sel[1:0], a, b, c, d
    );

    dmux4way_gate m3(
        efgh, sel[1:0], e, f, g, h
    );

endmodule
```

### Tabela de seleção do DMUX8Way

Considerando a entrada IN igual a 1:

| SEL | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| 000 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 001 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 010 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 011 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 100 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 101 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 110 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 111 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

Quando IN é igual a zero, todas as saídas permanecem em zero.

## 12. Fundamentos de Verilog HDL

| Elemento | Responsabilidade |
|---|---|
| module | Definição de um componente |
| input | Declaração de entrada |
| output | Declaração de saída |
| wire | Rede de conexão entre componentes |
| reg | Variável utilizada em atribuições procedurais |
| assign | Atribuição contínua |
| initial | Bloco executado no início da simulação |
| for | Repetição de operações no testbench |
| $display | Exibição de resultados |
| $monitor | Monitoramento de sinais |
| $fatal | Interrupção da simulação em caso de falha |
| $finish | Encerramento da simulação |
| endmodule | Finalização do módulo |

A diretiva `default_nettype none` evita a criação implícita
de redes não declaradas.

As atribuições contínuas descrevem operações concorrentes,
representando o paralelismo natural dos circuitos digitais.

## 13. Instalação do ambiente

No openSUSE Linux:

```bash
sudo zypper install vim git iverilog
```

A disponibilidade dos pacotes depende dos repositórios
configurados no sistema.

### Verificar as ferramentas

```bash
iverilog -V
vvp -V
git --version
vim --version
```

### Clonar o repositório

```bash
git clone https://github.com/estudante668/-logica_combinacional.git digital-logic-lab

cd digital-logic-lab
```

## 14. Compilação e execução

Na raiz do projeto:

```bash
mkdir -p build
```

Compilar:

```bash
iverilog -g2012 -Wall -s teste \
    -o build/teste \
    rtl/gates.v tb/teste.v
```

Executar:

```bash
vvp build/teste
```

### Compilar e executar em um único comando

```bash
iverilog -g2012 -Wall -s teste -o build/teste rtl/gates.v tb/teste.v && vvp build/teste
```

### Significado dos parâmetros

| Parâmetro | Função |
|---|---|
| -g2012 | Habilita SystemVerilog 2012 |
| -Wall | Habilita avisos do compilador |
| -s teste | Seleciona o módulo principal |
| -o build/teste | Define o arquivo de saída |
| rtl/gates.v | Código-fonte dos circuitos |
| tb/teste.v | Ambiente de verificação |
| vvp | Executa a simulação |
| && | Executa a simulação somente após compilação bem-sucedida |

## 15. Processo de engenharia e verificação

```text
Especificacao do circuito
           |
           v
    Algebra booleana
           |
           v
      Tabela-verdade
           |
           v
    Implementacao HDL
           |
           v
        Testbench
           |
           v
    Compilacao Icarus
           |
           v
      Simulacao VVP
           |
           v
  Verificacao funcional
           |
           v
       PASS / FAIL
           |
           v
   Controle de versoes
```

## 16. Engenharia de qualidade - QA

O projeto separa a implementação dos circuitos de seus
respectivos ambientes de verificação.

O testbench integrado apresenta as portas elementares
para conferência visual e incorpora verificações
automatizadas para os novos circuitos.

Exemplo de verificação automatizada:

```verilog
if (y_and16 !== 16'h8888)
    $fatal(1, "FAIL: AND16");
```

O operador `!==` permite identificar diferenças, incluindo
resultados indefinidos X ou de alta impedância Z.

### Cobertura funcional planejada

| Circuito | Cobertura |
|---|---|
| AND | 4 combinações binárias |
| OR | 4 combinações binárias |
| NAND | 4 combinações binárias |
| XOR | 4 combinações binárias |
| NOT | 2 combinações binárias |
| NOR | 4 combinações binárias |
| XNOR | 4 combinações binárias |
| MUX | 8 combinações binárias |
| DMUX | 4 combinações binárias |
| Not16 | 3 padrões representativos |
| And16 | 3 pares de barramentos |
| Or16 | 3 pares de barramentos |
| Mux16 | 4 casos representativos |
| Or8Way | 256 combinações binárias |
| Mux4Way16 | 4 seletores |
| Mux8Way16 | 8 seletores |
| DMux4Way | 8 combinações binárias |
| DMux8Way | 16 combinações binárias |

Os testes dos barramentos de 16 bits utilizam padrões
representativos, não todas as combinações possíveis.

## 17. Resultados esperados da simulação

### Circuitos elementares

```text
A B SEL | AND OR NAND XOR NOT NOR XNOR MUX | DA DB

0 0  0  |  0   0   1    0   1   1    1    0  | 0  0
0 1  0  |  0   1   1    1   1   0    0    0  | 0  0
1 0  0  |  0   1   1    1   0   0    0    1  | 1  0
1 1  0  |  1   1   0    0   0   0    1    1  | 1  0
0 0  1  |  0   0   1    0   1   1    1    0  | 0  0
0 1  1  |  0   1   1    1   1   0    0    1  | 0  0
1 0  1  |  0   1   1    1   0   0    0    0  | 0  1
1 1  1  |  1   1   0    0   0   0    1    1  | 0  1
```

### Circuitos de 16 bits

```text
A     = 1010101010101010
B     = 1100110011001100
NOT16 = 0101010101010101
AND16 = 1000100010001000
OR16  = 1110111011101110

MUX16 SEL=0 = 1010101010101010
MUX16 SEL=1 = 1100110011001100

PASS: Circuitos de 16 bits
```

### OR8Way

```text
IN=00000000 | OUT=0
IN=00000001 | OUT=1
IN=10000000 | OUT=1
IN=11111111 | OUT=1

PASS: 256 combinacoes OR8WAY
```

### MUX4Way16

```text
SEL=00 | OUT=1000 | PASS
SEL=01 | OUT=1001 | PASS
SEL=10 | OUT=1002 | PASS
SEL=11 | OUT=1003 | PASS
```

### MUX8Way16

```text
SEL=000 | OUT=1000 | PASS
SEL=001 | OUT=1001 | PASS
SEL=010 | OUT=1002 | PASS
SEL=011 | OUT=1003 | PASS
SEL=100 | OUT=1004 | PASS
SEL=101 | OUT=1005 | PASS
SEL=110 | OUT=1006 | PASS
SEL=111 | OUT=1007 | PASS
```

### DMUX4Way

```text
IN=1 SEL=00 | OUT=0001 | PASS
IN=1 SEL=01 | OUT=0010 | PASS
IN=1 SEL=10 | OUT=0100 | PASS
IN=1 SEL=11 | OUT=1000 | PASS
```

### DMUX8Way

```text
IN=1 SEL=000 | OUT=00000001 | PASS
IN=1 SEL=001 | OUT=00000010 | PASS
IN=1 SEL=010 | OUT=00000100 | PASS
IN=1 SEL=011 | OUT=00001000 | PASS
IN=1 SEL=100 | OUT=00010000 | PASS
IN=1 SEL=101 | OUT=00100000 | PASS
IN=1 SEL=110 | OUT=01000000 | PASS
IN=1 SEL=111 | OUT=10000000 | PASS
```

Os vetores de saída dos demultiplexadores são apresentados
do bit mais significativo para o menos significativo.

### Resultado final esperado

```text
====================================
PASS: Todas as verificacoes automaticas
18 circuitos simulados
====================================
```

### Estado da validação

As sete portas lógicas elementares foram verificadas
anteriormente no terminal openSUSE.

Os resultados apresentados para a suíte ampliada são
resultados esperados, que devem ser confirmados pela
execução do testbench atualizado.

A simulação funcional não representa, por si só, uma
validação de temporização física ou implementação em FPGA.

## 18. Engenharia de desempenho

O projeto explora a composição hierárquica de circuitos,
permitindo construir componentes complexos a partir de
módulos menores e reutilizáveis.

### Profundidade lógica dos multiplexadores

| Circuito | MUX elementares equivalentes | Níveis |
|---|---:|---:|
| MUX 2:1 | 1 | 1 |
| MUX16 | 16 | 1 |
| MUX4Way16 | 48 | 2 |
| MUX8Way16 | 112 | 3 |

O MUX8Way16 utiliza uma decomposição equivalente a
112 multiplexadores elementares, com três níveis
de multiplexação no caminho de dados.

Esses valores representam a arquitetura lógica,
não a quantidade física de células após síntese.

### Profundidade lógica dos demultiplexadores

| Circuito | DMUX elementares | Níveis |
|---|---:|---:|
| DMUX 1:2 | 1 | 1 |
| DMUX4Way | 3 | 2 |
| DMUX8Way | 7 | 3 |

### Modelo teórico de propagação

Considerando hipoteticamente um atraso de 1 ns por
nível de multiplexação:

| Circuito | Atraso teórico |
|---|---:|
| MUX16 | 1 ns |
| MUX4Way16 | 2 ns |
| MUX8Way16 | 3 ns |

Esses valores são ilustrativos e não representam
medições físicas realizadas no projeto.

### Conceitos de desempenho estudados

- Propagation delay.
- Contamination delay.
- Critical path.
- Logic depth.
- Latency.
- Throughput.
- Clock frequency.
- Spatial parallelism.
- Temporal parallelism.
- Pipelining.
- Setup time.
- Hold time.
- Fan-in.
- Fan-out.
- Hardware resource utilization.

## 19. Arquitetura hierárquica do hardware

```text
NIVEL 5 - COMPUTADOR EDUCACIONAL
              |
NIVEL 4 - CPU, MEMORIA E CONTROLE
              |
NIVEL 3 - ALU E REGISTRADORES
              |
NIVEL 2 - SOMADORES, MUX E DMUX
              |
NIVEL 1 - PORTAS LOGICAS
              |
NIVEL 0 - TRANSISTORES
```

A arquitetura representa a evolução planejada
do laboratório, partindo dos componentes elementares
até a construção de um computador educacional.

## 20. Aplicações profissionais

| Área | Aplicação |
|---|---|
| Computer Science | Fundamentos da computação |
| Computer Architecture | CPU, ALU e registradores |
| Hardware Engineering | Projeto de circuitos digitais |
| System Design | Composição hierárquica e modularidade |
| Embedded Systems | Controle de dispositivos |
| FPGA Engineering | Síntese e implementação de hardware |
| Cybersecurity | Operações binárias e criptografia |
| Network Engineering | Máscaras e manipulação de bits |
| Performance Engineering | Latência e caminhos críticos |
| Quality Assurance | Testes e verificação funcional |
| Operating Systems | Fundamentos da arquitetura do hardware |
| Cloud Computing | Fundamentos dos recursos computacionais |
| Data Engineering | Representação binária e processamento de dados |
| Artificial Intelligence | Fundamentos de aceleradores computacionais |

## 21. Roadmap de desenvolvimento

### Fase 1 - Lógica combinacional

- [x] AND
- [x] OR
- [x] NAND
- [x] XOR
- [x] NOT
- [x] NOR
- [x] XNOR
- [x] MUX
- [x] DMUX
- [x] Not16
- [x] And16
- [x] Or16
- [x] Mux16
- [x] Or8Way
- [x] Mux4Way16
- [x] Mux8Way16
- [x] DMux4Way
- [x] DMux8Way
- [ ] Confirmação da suíte integrada de testes
- [ ] Decoder 2:4
- [ ] Decoder 3:8
- [ ] Encoder
- [ ] Priority Encoder
- [ ] Comparator

### Fase 2 - Aritmética digital

- [ ] Half Adder
- [ ] Full Adder
- [ ] Ripple Carry Adder
- [ ] Somador de 8 bits
- [ ] Somador de 16 bits
- [ ] Incrementador de 16 bits
- [ ] Subtrator
- [ ] Multiplicador
- [ ] Carry Lookahead Adder
- [ ] ALU de 16 bits

### Fase 3 - Lógica sequencial

- [ ] SR Latch
- [ ] D Latch
- [ ] D Flip-Flop
- [ ] Enabled Flip-Flop
- [ ] Resettable Flip-Flop
- [ ] Registrador de 8 bits
- [ ] Registrador de 16 bits
- [ ] Shift Register
- [ ] Contador
- [ ] Máquina de estados finitos
- [ ] Moore FSM
- [ ] Mealy FSM
- [ ] Clock e Reset

### Fase 4 - Arquitetura de memória

- [ ] Bit Register
- [ ] Register16
- [ ] RAM8
- [ ] RAM64
- [ ] RAM512
- [ ] RAM4K
- [ ] RAM16K
- [ ] ROM
- [ ] Program Counter
- [ ] Memory Addressing
- [ ] Register File

### Fase 5 - Engenharia de desempenho

- [ ] Análise de atrasos de propagação
- [ ] Análise de caminhos críticos
- [ ] Setup time e hold time
- [ ] Frequência máxima de operação
- [ ] Paralelismo espacial
- [ ] Paralelismo temporal
- [ ] Pipeline
- [ ] Medição de latência
- [ ] Medição de throughput
- [ ] Comparação de arquiteturas
- [ ] Otimização de circuitos
- [ ] Síntese de hardware
- [ ] Análise de utilização de recursos

### Fase 6 - Arquitetura de computadores

- [ ] Datapath
- [ ] Control Unit
- [ ] Instruction Register
- [ ] Instruction Decoder
- [ ] Instruction Set Architecture
- [ ] Fetch
- [ ] Decode
- [ ] Execute
- [ ] Memory Access
- [ ] Write Back
- [ ] CPU de 16 bits
- [ ] Linguagem de máquina
- [ ] Assembly
- [ ] Computador educacional

### Fase 7 - Implementação física

- [ ] Yosys
- [ ] GTKWave
- [ ] Síntese lógica
- [ ] Netlist
- [ ] Static Timing Analysis
- [ ] FPGA
- [ ] Verificação física
- [ ] Benchmark de hardware

### Fase 8 - Automação e qualidade

- [ ] Testbench automatizado para todos os módulos
- [ ] Testes de regressão
- [ ] Testes de entradas indefinidas
- [ ] Geração automatizada de relatórios
- [ ] Makefile
- [ ] GitHub Actions
- [ ] Continuous Integration
- [ ] Documentação técnica dos experimentos

## 22. Referências bibliográficas

### Digital Design and Computer Architecture

David Money Harris e Sarah L. Harris.

2ª edição.

Principais assuntos:

- Álgebra booleana.
- Lógica combinacional.
- Lógica sequencial.
- Circuitos digitais.
- Linguagens de descrição de hardware.
- Arquitetura de computadores.
- Microarquitetura.
- Sistemas de memória.

### The Elements of Computing Systems

Noam Nisan e Shimon Schocken.

2ª edição.

Projeto educacional Nand2Tetris.

Principais assuntos:

- Boolean Logic.
- Boolean Arithmetic.
- Memory.
- Machine Language.
- Computer Architecture.
- Assembler.
- Virtual Machine.
- Compiler.
- Operating System.

Este laboratório utiliza Verilog HDL como implementação
independente dos conceitos estudados. Não utiliza o HDL
educacional específico do simulador Nand2Tetris.

### Computer Organization and Design

David A. Patterson e John L. Hennessy.

Principais assuntos:

- Organização de computadores.
- Arquitetura de processadores.
- Instruction Set Architecture.
- Datapath.
- Pipeline.
- Hierarquia de memória.
- Paralelismo.
- Desempenho computacional.

## 23. Referências técnicas

- [Icarus Verilog](https://steveicarus.github.io/iverilog/)
- [Nand2Tetris](https://www.nand2tetris.org/)
- [MIT - Computation Structures](https://computationstructures.org/)
- [MIT OpenCourseWare](https://ocw.mit.edu/)
- [Yosys](https://yosyshq.net/yosys/)
- [GTKWave](https://gtkwave.github.io/gtkwave/)
- [openSUSE](https://www.opensuse.org/)
- [Git](https://git-scm.com/)
- [GitHub Docs](https://docs.github.com/)

## 24. Autor

Fabricio

Projeto independente de formação e desenvolvimento
de competências em:

- Ciência da Computação.
- Arquitetura de Computadores.
- Engenharia de Hardware.
- Engenharia de Software.
- Engenharia de Desempenho.
- System Design.
- Engenharia de Dados.
- Infraestrutura Linux.
- Cloud Computing.

## 25. Status do projeto

Em desenvolvimento contínuo.

Etapa atual: lógica combinacional, barramentos de
16 bits, multiplexadores, demultiplexadores e
verificação funcional.

Próxima etapa: aritmética digital, Half Adder,
Full Adder e construção progressiva de uma ALU.
