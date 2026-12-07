global show

extern printf

section .rodata
    format_char db "%c ", 0
    new_line db "", 10, 0
    format_idx db " %d", 0
    format_start_idx db "%d ", 0
    space db " ", 0

section .text

show:

    push rbp
    mov rbp, rsp

    push r15
    sub rsp, 8

    push rdi
    push rsi
    push rdx
    push rcx
    push r12
    push r13

    xor rsi, rsi
    xor rbx, rbx
    xor r12, r12
    xor r14, r14

    xor r15, r15
    mov r14, rdi

    mov rdi, space
    xor rax, rax
    call printf

    indexes_loop:

        mov rdi, format_idx
        mov rsi, r15
        xor rax, rax
        call printf

        inc r15
        cmp r15, 9
        jle indexes_loop

    mov rdi, new_line
    xor rax, rax
    call printf

    xor r15, r15

    mov r12, 10


    mov rdi, format_start_idx
    mov rsi, r15
    xor rax, rax
    call printf

    inc r15

    elements:

        xor rdi, rdi
        cmp rbx, 0
        je no_endline

        mov rax, rbx
        xor rdx, rdx
        div r12

        cmp rdx, 0
        jne no_endline

        mov rdi, new_line
        xor eax, eax
        call printf

        mov rdi, format_start_idx
        mov rsi, r15
        xor rax, rax
        call printf

        inc r15

        no_endline:

        mov rdi, format_char
        movzx rsi, byte [r14 + rbx]
        xor eax, eax
        call printf


        inc rbx
        cmp rbx, 99
        jle elements

    mov rdi, new_line
    xor eax, eax
    call printf

    xor eax, eax

    pop r13
    pop r12
    pop rcx
    pop rdx
    pop rsi
    pop rdi

    add rsp, 8
    pop r15

    pop rbp
    ret

