.global _start
.intel_syntax noprefix

_start:
	call askquestion
	call getinput
	mov r12, rax
	call cipher
	call showcipher
	call exit

cipher:
	mov rbx, r12
	mov r9, 0
	lea r10, [buffer]
	lea r11, [input]

cipher_loop:
	cmp r9, rbx
	jge cipher_done
	
	mov al, byte ptr [r11 + r9]
	
	cmp al, 10
	je cipher_next	

	add al, 3

cipher_next:
	mov byte ptr [r10 + r9], al

	inc r9
	jmp cipher_loop
cipher_done:
	ret


showcipher:
	mov rax, 1
	mov rdi, 1
	lea rsi, [buffer]
	mov rdx, r12
	syscall
	ret
	
getinput:
	mov rax, 0
	mov rdi, 0
	lea rsi, [input]
	mov rdx, 100
	syscall
	ret
	
askquestion:
	mov rax, 1
	mov rdi, 1
	lea rsi, [question]
	mov rdx, 18
	syscall
	ret

exit:
	mov rax, 60
	mov rdi, 205
	syscall
	ret
	
question:
	.ascii "Enter your word: "

.section .bss
input:
	.skip 100

.section .bss
buffer:
	.skip 100
