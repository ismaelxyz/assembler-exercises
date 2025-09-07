[section .rodata]
mensaje:
.data: db "Hello, World!", 10, 0
.size: equ $ - .data - 1

[section .text]
[global _start]

_start:
    ; write message to terminal
    mov rax, 1
    mov rdi, 1
    mov rsi, mensaje.data
    mov rdx, mensaje.size
    syscall

    ; exit program
    mov rax, 60
    mov rdi, 0
    syscall
