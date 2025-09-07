[section .text]
[global _start]

_start:
    ; exit program
    mov rax, 60
    xor rdi, 0
    syscall