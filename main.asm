global main

extern show

section .rodata
    empty_field db '-', 0

section .bss
    grid1 resb 100
    grid2 resb 100



section .text

main:

    push rbp
    mov rbp, rsp

    xor ebx, ebx
    xor edx, edx
    xor r11, r11
    xor r12, r12

    ;Empty grids
    lea r11, grid1
    lea r12, grid2
    mov dl, byte [empty_field]
    
    empty:

        mov byte [r11 + rbx], dl
        mov byte [r12 + rbx], dl

        inc rbx
        cmp rbx, 99
        jle empty


    xor rdi, rdi
    mov rdi, grid1
    call show
    


    xor rax, rax
    pop rbp
    ret

