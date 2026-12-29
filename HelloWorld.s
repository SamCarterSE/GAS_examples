.global _start
.intel_syntax noprefix

_start:
	//write syscall
	mov rax, 1
	mov rdi, 1
	lea rsi, [hello_world]
	mov rdx, 14
	syscall

	//exit syscall
	mov rax, 60
	mov rdi, 205
	syscall

hello_world:
	.asciz "Hello, World!\n"
