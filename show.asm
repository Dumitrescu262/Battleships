global show

extern printf

section .rodata
    format_char db "%d ", 0
    new_line db "", 10, 0

section .text

show:

    push rbp
    mov rbp, rsp

    push rdi
    push rsi
            
    xor rsi, rsi
    xor rbx, rbx
    xor r12, r12
    xor r14, r14

    mov r12, 10
    mov r14, rdi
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

    pop rsi
    pop rdi
    
    pop rbp
    ret

