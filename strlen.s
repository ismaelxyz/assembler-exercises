[section .rodata]
message:
.data: db "Hello, World", 10, 0

[section .text]
[global _start]

_start:
    ; get string length
    mov rdi, message.data
    call strlen
    mov rdx, rax
    mov rsi, message.data

    ; write message to terminal
    mov rax, 1
    mov rdi, 1
    syscall

    ; exit program
    mov rax, 60
    mov rdi, 0
    syscall

strlen:
    xor rax, rax

.loop_init:
    cmp byte [rdi+rax], 0
    je  .loop_fini
    inc rax
    jmp .loop_init

.loop_fini:
    ret
