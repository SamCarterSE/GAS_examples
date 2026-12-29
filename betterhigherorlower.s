.global _start
.intel_syntax noprefix

_start:
	jmp loop
loop:
	mov rax, 1
	mov rdi, 1
	lea rsi, [question]
	mov rdx, 30
	syscall

	mov rax, 0
	mov rdi, 0
	lea rsi, [input]
	mov rdx, 100
	syscall

	//rbx: var ascii string length, r8: counter, r9: result, r10: current digit
	mov rbx, rax
	
	mov r8, 0 
	mov r9, 0
	movzx r10, byte ptr[input + r8]

	jmp atoi_loop

atoi_loop:
	cmp r8, rbx
	jge finished_atoi
	
	movzx r10, byte ptr [input + r8]

	cmp r10, 10
	je finished_atoi

	sub r10, 48
	imul r9, 10
	add r9, r10

	inc r8

	jmp atoi_loop

finished_atoi:
	cmp r9, 1234
	je correct
	jg bigger

	jmp smaller

correct:
	mov rax, 1
	mov rdi, 1
	lea rsi, [correct_msg]
	mov rdx, 25
	syscall
	jmp exit

bigger:
	mov rax, 1
	mov rdi, 1
	lea rsi, [bigger_msg]
	mov rdx, 23
	syscall
	jmp loop

smaller:
	mov rax, 1
	mov rdi, 1
	lea rsi, [lower_msg]
	mov rdx, 22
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
	.asciz "you guessed the number.\n"

question:
	.ascii "type in a string of numbers: "
.section .bss
input:
	.skip 100

