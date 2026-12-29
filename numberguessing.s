.global _start
.intel_syntax noprefix

_start:
	jmp loop
loop:
	//print question
	mov rax, 1
	mov rdi, 1
	lea rsi, [question]
	mov rdx, 18
	syscall

	//read syscall
	mov rax, 0
	mov rdi, 0
	lea rsi, [input]
	mov rdx, 100
	syscall

	//store input in rbx	
	mov rbx, rax

	//print value
	mov rax, 1
	mov rdi, 1
	lea rsi, [input]
	mov rdx, rbx
	syscall

	//compare values
	lea rsi, [input]
	lea rdi, [number]

	mov al, byte ptr[rsi]
	cmp al, byte ptr[rdi]
	jne wrong

	mov al, byte ptr[rsi + 1]
	cmp al, byte ptr[rdi + 1]
	jne wrong
		
	jmp correct

wrong:
	mov rax, 1
	mov rdi, 1
	lea rsi, [incorrect]
	mov rdx, 30
	syscall
	jmp loop

correct:
	mov rax, 1
	mov rdi, 1
	lea rsi, [correct_msg]
	mov rdx, 28
	syscall
	jmp exit

exit:
	mov rax, 60
	mov rdi, 205
	syscall

question:
	.asciz "Guess the number: "
correct_msg:
	.ascii "You got the number correct.\n"
incorrect:
	.ascii "You guessed the wrong number.\n"
	
number:
	.ascii "23"

.section .bss
input:
	.skip 100
