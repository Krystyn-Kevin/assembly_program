section .data
p1 db "1.Enter any number from 0-5: ",0
l1 equ $ -p1
p2 db "2.Enter any number from 0-4: ",0
l2 equ $ -p2
a1 db "Sum is: ",0
l3 equ $ -a1
newline db 10

section .bss
i1 resb 2
i2 resb 2
r resb 1

section .text
global _start

_start:
;1st input
mov rax,1
mov rdi,1
mov rsi,p1
mov rdx,l1
syscall

mov rax,0
mov rdi,0
mov rsi,i1
mov rdx,2
syscall

;2nd input
mov rax,1
mov rdi,1
mov rsi,p2
mov rdx,l2
syscall

mov rax,0
mov rdi,0
mov rsi,i2
mov rdx,2
syscall

;ascii to raw conversion
mov al,[i1]
mov bl,[i2]
sub al,'0'
sub bl,'0'

;summation
add al,bl

;raw to ascii conversion
add al,'0'
mov [r],al

;display
mov rax,1
mov rdi,1
mov rsi,a1
mov rdx,l3
syscall

mov rax,1
mov rdi,1
mov rsi,r
mov rdx,1
syscall

;newline
mov rax,1
mov rdi,1
mov rsi,newline
mov rdx,1
syscall

;exit
mov rax,60
mov rdi,0
syscall


