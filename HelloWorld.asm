section .data
    msg db "Hello, World!", 10
    len equ $ - msg

section .text
    global _start

_start:
    sub rsp, 8

    mov rax, 0x2000004
    mov rdi, 1
    lea rsi, [rel msg]
    mov rdx, len
    syscall

    mov rax, 0x2000001
    xor rdi, rdi
    syscall