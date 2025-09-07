# NASM examples for Linux (x86 32/64-bit)

Small collection of minimal NASM assembly programs for Linux. It includes both 32-bit (int 0x80) and 64-bit (syscall) examples.

## Requirements
- nasm
- binutils (ld)
- To link 32-bit binaries on x86_64 use `ld -m elf_i386`

## Program summary
- `basic.s` (x86_64): minimal program that just calls `exit(0)`.
- `hello_world.s` (x86_32): prints "Hello World" using `int 0x80` (`sys_write`) and exits with `sys_exit`.
- `print.s` (x86_64): prints "Hello, World!" using the `write` syscall and exits.
- `stack.s` (x86_64): manual function-like flow using the stack; prints inside `example` and returns to the caller.
- `strlen.s` (x86_64): implements `strlen` (scans until `\0`) and uses it to write a string to stdout.

## Build and run

### main (32-bit)
```bash
nasm -f elf32 main.s -o main.o
ld -m elf_i386 main.o -o main
./main
```

# basic
64-bit program that exits immediately.
```bash
nasm -felf64 basic.s -o basic.o
ld basic.o -o program
./program
```

### print (64-bit)
```bash
nasm -felf64 print.s -o print.o
ld print.o -o print
./print
```

### strlen (64-bit)
```bash
nasm -felf64 strlen.s -o strlen.o
ld strlen.o -o strlen
./strlen
```

# Debug
64-bit example with debug symbols (handy to inspect the stack/flow).
```bash
nasm -felf64 stack.s -g -o stack.o
ld stack.o -o stack
./stack
```

## Notes
- 64-bit examples use System V registers: `rax`, `rdi`, `rsi`, `rdx`, ...; 32-bit uses `eax`, `ebx`, `ecx`, `edx` with `int 0x80`.
- No libc is used: these are minimal binaries that call the kernel directly.
- If your system lacks a 32-bit toolchain, install the appropriate multilib packages to enable linking with `-m elf_i386`.
