# Digital Logic Engineering Lab

![Verilog HDL](https://img.shields.io/badge/HDL-Verilog-blue)
![Linux](https://img.shields.io/badge/Linux-openSUSE-73BA25)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)

## Sobre o projeto

Laboratório de engenharia computacional voltado ao estudo e à implementação de circuitos digitais utilizando Verilog HDL. O projeto explora lógica combinacional, álgebra booleana, modularidade, operações bit a bit e verificação funcional de hardware, partindo de portas lógicas até a construção de componentes de um processador educacional.

O desenvolvimento é realizado no openSUSE Linux, com Vim, Icarus Verilog e Git.

## Objetivos

- Implementar circuitos digitais a partir de especificações matemáticas e tabelas-verdade.
- Desenvolver módulos reutilizáveis e compreender o paralelismo em hardware.
- Compilar, simular e verificar circuitos com testbenches.
- Evoluir para unidades aritméticas, registradores, memória e microarquitetura.
- Estudar desempenho, temporização e confiabilidade de hardware em etapas posteriores.

## Implementação atual

O arquivo `rtl/gates.v` contém sete módulos combinacionais de um bit:

| Módulo | Operação | Expressão Verilog |
|---|---|---|
| `and_gate` | AND | `a & b` |
| `or_gate` | OR | `a \| b` |
| `nand_gate` | NAND | `~(a & b)` |
| `xor_gate` | XOR | `a ^ b` |
| `not_gate` | NOT | `~a` |
| `nor_gate` | NOR | `~(a \| b)` |
| `xnor_gate` | XNOR | `~(a ^ b)` |

Exemplo de implementação:

```verilog
module and_gate(input wire a, b, output wire y);
    assign y = a & b;
endmodule
```

A atribuição contínua `assign` descreve uma relação combinacional entre entradas e saída. A diretiva `` `default_nettype none `` ajuda a detectar redes não declaradas.

## Estrutura do projeto

```text
digital-logic-lab/
├── rtl/
│   └── gates.v          # Módulos de hardware
├── tb/
│   └── teste.v          # Testbench das portas lógicas
├── build/               # Arquivos gerados localmente
└── README.md
```

A estrutura acima apresenta os arquivos principais da etapa validada; outros módulos poderão ser incorporados ao longo do projeto.

## Tecnologias e pré-requisitos

- Verilog HDL
- openSUSE Linux
- Vim
- Icarus Verilog (`iverilog` e `vvp`)
- Git

Instalação, caso os pacotes estejam disponíveis nos repositórios configurados:

```bash
sudo zypper install vim git iverilog
```

## Compilação e execução

Na raiz do repositório, execute:

```bash
mkdir -p build
iverilog -s teste -o build/teste rtl/gates.v tb/teste.v
vvp build/teste
```

O compilador elabora os módulos, selecionando `teste` como módulo principal. O `vvp` executa a simulação.

## Resultados da verificação funcional

Saída obtida no terminal openSUSE:

```text
A B | AND OR NAND XOR NOT NOR XNOR
0 0 |  0   0   1    0   1   1    1
0 1 |  0   1   1    1   1   0    0
1 0 |  0   1   1    1   0   0    0
1 1 |  1   1   0    0   0   0    1
```

- 7 módulos simulados.
- 4 combinações binárias de entrada.
- 28 resultados observados e conferidos com as tabelas-verdade (incluindo repetições de NOT).
- 26 combinações distintas considerando a aridade de cada porta.

A etapa atual utiliza conferência funcional dos resultados exibidos pelo testbench. Ainda não representa uma validação de temporização física, síntese em FPGA ou uma suíte de testes com asserções automatizadas.

## Aplicações reais dos fundamentos

| Área | Aplicação |
|---|---|
| Arquitetura de computadores | ALU, comparadores, circuitos de controle |
| Redes | Máscaras de sub-rede e operações de bits |
| Sistemas embarcados | Manipulação de registradores e sinais |
| Cibersegurança | Operações de bits empregadas em algoritmos criptográficos |
| QA | Verificação funcional por tabelas-verdade |
| Engenharia de desempenho | Estudo de caminhos críticos e otimização de circuitos |

## Roadmap

- [x] Implementação das sete portas lógicas.
- [x] Compilação e simulação no openSUSE.
- [x] Conferência dos resultados binários.
- [ ] Operações lógicas de 8 bits.
- [ ] Half Adder e Full Adder.
- [ ] Somador de 8 bits.
- [ ] Multiplexadores e decodificadores.
- [ ] Testes automatizados com asserções.
- [ ] ALU de 8 bits.
- [ ] Flip-flops, registradores e memória.
- [ ] Análise de temporização e síntese de hardware.
- [ ] Processador educacional.

## Referências de estudo

- David Money Harris e Sarah L. Harris. *Digital Design and Computer Architecture*, 2ª edição, capítulo 2.
- [Icarus Verilog](https://steveicarus.github.io/iverilog/)
- [MIT — Computation Structures](https://computationstructures.org/)
- [Nand2Tetris](https://www.nand2tetris.org/)

## Autor

Fabricio — projeto de estudo e desenvolvimento de competências em ciência da computação, arquitetura de computadores e engenharia de hardware.
