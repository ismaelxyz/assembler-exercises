# NASM examples for Linux (x86 32/64-bit)

Small collection of assembly scripts that show, in a simple way, how a program talks to Linux using system calls and how the stack works. The goal is to read and run them without getting too deep into technical details.

## Requirements
- NASM
- binutils (ld)
- To link 32-bit binaries on x86_64, use `ld -m elf_i386`

## How to build and run (quick)
- 64-bit (ELF):
	```sh
	nasm -felf64 basic.s -o basic.o
	ld basic.o -o basic
	./basic
	```
- 32-bit (ELF, example `hello_world.s`):
	```sh
	nasm -felf32 hello_world.s -o hello_world.o
	ld -m elf_i386 hello_world.o -o hello_world
	./hello_world
	```

Note: No libc is used; everything goes straight to the kernel (syscalls). On most x86_64 distros you can run 32‑bit binaries out of the box; if your kernel doesn’t allow it, you’ll get an error when running.

## What each script does
Short, jargon-free explanation of each file—what it does, what it’s for, and why it’s written that way.

### `basic.s`
Minimal program that exits immediately. It’s a skeleton to verify assembling and linking are working, with no extras or dependencies. Written in the simplest possible way: a direct system call to exit, nothing else.

### `hello_world.s` (32-bit)
Prints "Hola mundo" using the classic 32-bit interface with `int 0x80`, then exits. It shows how system services were requested in older or compatibility scenarios and lets you compare this approach with modern 64-bit code. It keeps 32-bit registers and conventions to faithfully reflect that style.

### `print.s` (64-bit)
Writes "Hello, World!" to standard output using 64-bit system calls and then exits. It’s a direct example of printing with the modern path (`syscall`). The message length is computed at assemble time and the trailing null is excluded, showing a neat way to prepare the data.

### `strlen.s`
Counts a string’s length byte by byte until the terminator and reuses that result to write the message. It demonstrates a simple loop and a “function” pattern that takes a pointer, returns a value, and chains that value into another operation (writing). It makes memory and register work explicit without external helpers.

### `stack.s`
Demonstrates a function call by manually managing the stack: it saves context, prints a message inside the “function,” and jumps back to the exact origin. It illustrates how the return address and the stack frame enable entering and leaving code sections, revealing the real mechanism behind higher-level abstractions.

## Quick tips
- If you hit link errors, ensure the object format (`-felf32`/`-felf64`) and `ld` mode match the code.
- To inspect control flow, assemble with debug symbols (add `-g`) and use `gdb`.