# Projeto 2 (SB - 2022.2): Montador
Projeto 2 de Software Básico, disciplina ofertada na Universidade de Brasília (UnB) no semestre 2022.2. Desenvolvido por <a href="https://github.com/EduardoFMC">Eduardo Ferreira Marques Cavalcante</a> e <a href="https://github.com/ciriatico">Gabriel Mendes Ciriatico Guimarães</a>.

## Descrição ##
O trabalho implementa um tradutor em C++ da linguagem hipotética vista em aula para código em IA-32 (padrão INTEL). A etapa de pré-processamento do montador da linguagem hipotética é mantida.

## Início rápido ##

Requer `g++`, `make` e `nasm` (Debian/Ubuntu: `sudo apt install g++ make nasm`). Traduz, monta, liga e executa de uma vez:

```bash
make executar ARQ=tests/equtest.asm
```

O exemplo lê um número e mostra seus dígitos em binário, do menos para o mais significativo. Abaixo, o passo a passo manual, feito de dentro da pasta `src`.

## Especificações ##
O sistema operacional utilizado no desenvolvimento do projeto foi Ubuntu 22.04.1 LTS.

## Funções de leitura e escrita em IA-32 ##

As funções feitas para leitura e escrita de caracteres, strings e números inteiros podem ser encontradas no arquivo asm_file.asm

## Execução ##

### Compilar o montador ###

É necessário compilar o montador que traduzirá o código de linguagem hipotética para IA-32.

<code>g++ -std=c++17 -o montador main.cpp</code>

### Traduzir Assembly hipotético ###

Para traduzir o código em Assembly hipotético, é preciso passar o nome do arquivo .asm na chamada do montador. O código em IA-32 será escrito com o mesmo nome, com extensão .S.

<code>./montador filename.asm</code>

### Compilar o código em IA-32 ###

Com o arquivo objeto traduzido, obtemos o filename.S, que pode ser compilado via nasm.

<code>nasm -f elf -o output.o filename.S</code>

### Ligar o código Assembly ###

Agora, é preciso ligar o arquivo de saída.

<code>ld -m elf_i386 -o output output.o</code>

### Executar o código ###

<code>./output</code>

---

> **Sobre esta versão:** o projeto original foi feito sem IA. Em 24/12/2026, o repositório foi revitalizado com auxílio de IA (Claude). [Ver a versão original](https://github.com/ciriatico/Montador-IA-32/tree/v1.0.0).
>
> O que a IA fez:
> - Corrigiu um loop infinito, que enchia o disco, ao rodar o montador fora da pasta `src`.
> - Adicionou `Makefile` e início rápido.
