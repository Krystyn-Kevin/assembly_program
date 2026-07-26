section .data
num1 db 3
num2 db 3
result db 0,10

section .text
global _start

_start:
mov al,[num1]
mov bl,[num2]

add al,bl

add al,48
mov [result], al

mov rax, 1
mov rdi, 1
mov rsi, result
mov rdx, 2
syscall

mov rax, 60
mov rdi, 0
syscall
