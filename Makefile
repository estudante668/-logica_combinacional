
# Digital Logic Lab
# openSUSE + Icarus Verilog

.DEFAULT_GOAL := test

IVERILOG ?= iverilog
VVP ?= vvp
FLAGS ?= -g2012 -Wall

RTL := $(sort $(wildcard rtl/*.v rtl/*.sv))
TB := $(sort $(wildcard tb/*.v tb/*.sv))

TESTS := $(sort $(basename $(notdir $(TB))))
ALIASES := $(patsubst tb_%,%,$(filter tb_%,$(TESTS)))
ALIASES := $(filter-out $(TESTS),$(ALIASES))

.PHONY: all test list clean $(TESTS) $(ALIASES)

all: test

test: $(TESTS)
	@test -n "$(TESTS)" || { echo "ERRO: nenhum testbench em tb/"; exit 1; }
	@echo "Todos os testbenches executados sem erro."

list:
	@echo "Testbenches disponiveis: $(TESTS)"
	@echo "Atalhos: $(ALIASES)"

ifneq ($(strip $(TESTS)),)
$(TESTS):
	@mkdir -p build
	$(IVERILOG) $(FLAGS) -s $@ -o build/$@ $(RTL) $(filter tb/$@.v tb/$@.sv,$(TB))
	$(VVP) build/$@
endif

ifneq ($(strip $(ALIASES)),)
$(ALIASES): %: tb_%
endif

clean:
	rm -rf build/

