global main

extern show
extern build

section .bss
    grid1 resb 100
    grid2 resb 100


section .text

main:

    push rbp
    mov rbp, rsp

    xor rdi, rdi
    lea rdi, grid1
    call build
    
    xor rax, rax
    pop rbp
    ret

