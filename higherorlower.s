.global _start
.intel_syntax noprefix

_start:
	jmp loop

loop:
	mov rax, 1
	mov rdi, 1
	lea rsi, [question]
	mov rdx, 23
	syscall

	mov rax, 0
	mov rdi, 0
	lea rsi, [input]
	mov rdx, 100
	syscall
	
	lea rbx, [input]

	mov al, byte ptr[rbx]
	cmp al, '4'
	je correct
	jg bigger
	
	jmp smaller
correct:
	mov rax, 1
	mov rdi, 1
	lea rsi, [correct_msg]
	mov rdx, 22
	syscall
	jmp exit

bigger:
	mov rax, 1
	mov rdi, 1
	lea rsi, [bigger_msg]
	mov rdx, 21
	syscall
	jmp loop

smaller:
	mov rax, 1
	mov rdi, 1
	lea rsi, [lower_msg]
	mov rdx, 24
	syscall
	jmp loop

exit:
	mov rax, 60
	mov rdi, 205
	syscall

bigger_msg:
	.asciz "the number is lower.\n"

lower_msg:
	.asciz "the number is bigger.\n"

correct_msg:
	.asciz "u guessed the number.\n"

question:
	.asciz "Enter a number (0-9): "

.section .bss
input:
	.skip 100
