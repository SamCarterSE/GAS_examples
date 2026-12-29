.global _start
.intel_syntax noprefix

_start:
	mov rax, 0
	mov rdi, 0
	lea rsi, [input]
	mov rdx, 100
	syscall
	
	mov rbx, rax

	//write syscall for baseprint
	mov rax, 1
	mov rdi, 1
	lea rsi, [baseprint] 
	mov rdx, 7
	syscall
	
	mov rax, 1
	mov rdi, 1
	lea rsi, [input]
	mov rdx, rbx
	syscall

	//exit syscall
	mov rax, 60
	mov rdi, 205
	syscall

baseprint:
	.asciz "Hello, "
.section .bss
input:
	.skip 100
