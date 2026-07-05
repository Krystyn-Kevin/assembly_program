section .data
	x db "10",10
	len equ $ - x
section .text
	global _start
_start:
	mov rax,1
	mov rdi,1
	mov rsi,x
	mov rdx,len
	syscall
	mov rax,60
	mov rdi,0
	syscall
