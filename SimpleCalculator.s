.global _start
.intel_syntax noprefix

_start:
	//add 2 numbers
	mov rbx, 9
	add rbx, 14

	//exit syscall
	mov rax, 60
	mov rdi, 205
	syscall
