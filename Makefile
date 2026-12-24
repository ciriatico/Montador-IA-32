# Requer g++, nasm e binutils (ld). Debian/Ubuntu: sudo apt install g++ make nasm
CXXFLAGS ?= -std=c++17 -O2

montador: $(wildcard src/*)
	$(CXX) $(CXXFLAGS) -o $@ src/main.cpp

# Traduz, monta, liga e executa: make executar ARQ=tests/equtest.asm
ARQ ?= tests/equtest.asm
BASE = $(basename $(ARQ))
executar: montador
	./montador $(ARQ)
	nasm -f elf -o $(BASE).o $(BASE).S
	ld -m elf_i386 -o $(BASE).out $(BASE).o
	./$(BASE).out

clean:
	rm -f montador tests/*.S tests/*.o tests/*.out

.PHONY: executar clean
