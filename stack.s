[section .rodata]
message:
.data: db "entered example()", 10
.size: equ $ - .data

[section .text]
[global _start]
_start:
	; call example function
	mov rax, ($ + 13)	; rax = (current_address + offset)
	push rax		; save rax to stack
	jmp example		; jump to function

	; exit program
	mov rax, 60
	mov rdi, 0
	syscall

example:
	; set up our function's stack
	push rbp
	mov  rbp, rsp

	; print message to screen
	; so that we know we have entered this function
	mov rax, 1
	mov rdi, 1
	mov rsi, message.data
	mov rdx, message.size
	syscall

	; get our function's stack out of the way
	pop rbp

	; return to where we were called
	pop rax 		; get the address to which we need to jump 
	jmp rax			; return to where we came from
