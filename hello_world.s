section .data
    mensaje db "Hola mundo", 10  ; Message with newline
    longitud equ $ - mensaje     ; Compute message length

section .text
    global _start

_start:
    ; syscall write(fd=1, buf=mensaje, count=longitud)
    mov eax, 4          ; syscall number 4 = sys_write
    mov ebx, 1          ; fd = 1 (stdout)
    mov ecx, mensaje    ; pointer to message
    mov edx, longitud   ; message length
    int 0x80            ; kernel interrupt

    ; syscall exit(status=0)
    mov eax, 1          ; syscall number 1 = sys_exit
    xor ebx, ebx        ; status = 0
    int 0x80            ; kernel interrupt
