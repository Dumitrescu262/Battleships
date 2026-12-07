global build

extern show
extern printf
extern scanf
extern isdigit

section .rodata

    clear_screen db 27, "[2J", 27, "[3J", 27, "[H", 0

    divider db '----------------------------------------------------------------------------------------------', 10, 0
    empty_field db '-', 0
    new_line db "", 10, 0
    index_msg db "Choose the position (two coordinates separated by space)!", 10, 0

    shinano_place db "Place your Shinano ship!", 10, 0
    yamato_place db "Place your Yamato ships!", 10, 0
    belfast_place db "Place your Belfast ships!", 10, 0

    shinano_error db "The Shinano ship can't be placed there, try again!", 10, 0
    yamato_error db "The Yamato ship can't be placed there, try again!", 10, 0
    belfast_error db "The Belfast ship can't be placed there, try again!", 10, 0

    shinano_success db "The Shinano ship was succesfully placed!", 10, 0
    yamato_success db "The Yamato ship was succesfully placed!", 10, 0
    belfast_success db "The Belfast ship was succesfully placed!", 10, 0

    wrong_character db "Coordinates or direction not valid, try again!", 10, 0
    direction db "Choose the ship's direction", 10
              db "'D' for down, 'U' for up, 'L' for left, 'R' for right", 10, 0

    format_index db "%ld %ld", 0
    format_char db " %c", 0

    placed_shinano db "%ld/%ld Shinano ships", 10, 0
    placed_yamato db "%ld/%ld Yamato ships", 10, 0
    placed_belfast db "%ld/%ld Belfast ships", 10, 0


section .data

    x dq 0
    y dq 0
    dir db 0
    player_label dq 0


section .text

validate_input:
    
    mov rcx, 1

    cmp r8, 0
    jl not_valid_input

    cmp r8, 9
    jg not_valid_input

    cmp r9, 0
    jl not_valid_input

    cmp r9, 9
    jg not_valid_input

    cmp r10, 'U'
    je valid_input

    cmp r10, 'D'
    je valid_input

    cmp r10, 'L'
    je valid_input

    cmp r10, 'R'
    je valid_input

    not_valid_input:
        xor rcx, rcx
        
    valid_input:
        ret


shinano_placement:

    mov rcx, 1
    shinano_placement_up:

        cmp r10, 'U'
        jne shinano_placement_down

        xor rax, rax
        mov rax, r8
        sub rax, 4
        cmp rax, 0
        jl shinano_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        sub rax, 10
        inc r13
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b

        inc r13

        jmp shinano_was_placed

    shinano_placement_down:

        cmp r10, 'D'
        jne shinano_placement_left

        xor rax, rax
        mov rax, r8
        add rax, 4
        cmp rax, 9
        jg shinano_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp shinano_was_placed


    shinano_placement_left:

        cmp r10, 'L'
        jne shinano_placement_right

        xor rax, rax
        mov rax, r9
        sub rax, 4
        cmp rax, 0
        jl shinano_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp shinano_was_placed


    shinano_placement_right:

        xor rax, rax
        mov rax, r9
        add rax, 4
        cmp rax, 9
        jg shinano_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp shinano_was_placed

    shinano_invalid_placement:
        xor rcx, rcx
    
    shinano_was_placed:
        ret


yamato_placement:

    mov rcx, 1
    yamato_placement_up:

        cmp r10, 'U'
        jne yamato_placement_down

        xor rax, rax
        mov rax, r8
        sub rax, 3
        cmp rax, 0
        jl yamato_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        sub rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        sub rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        sub rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp yamato_was_placed

    yamato_placement_down:

        cmp r10, 'D'
        jne yamato_placement_left

        xor rax, rax
        mov rax, r8
        add rax, 3
        cmp rax, 9
        jg yamato_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        add rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        add rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        add rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp yamato_was_placed


    yamato_placement_left:

        cmp r10, 'L'
        jne yamato_placement_right

        xor rax, rax
        mov rax, r9
        sub rax, 3
        cmp rax, 0
        jl yamato_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        dec rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        dec rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        dec rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp yamato_was_placed


    yamato_placement_right:

        xor rax, rax
        mov rax, r9
        add rax, 3
        cmp rax, 9
        jg yamato_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        inc rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        inc rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement
        inc rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne yamato_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp yamato_was_placed

    yamato_invalid_placement:
        xor rcx, rcx
    
    yamato_was_placed:
        ret


belfast_placement:

    mov rcx, 1
    belfast_placement_up:

        cmp r10, 'U'
        jne belfast_placement_down

        xor rax, rax
        mov rax, r8
        sub rax, 2
        cmp rax, 0
        jl belfast_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        sub rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        sub rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        sub rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp belfast_was_placed

    belfast_placement_down:

        cmp r10, 'D'
        jne belfast_placement_left

        xor rax, rax
        mov rax, r8
        add rax, 2
        cmp rax, 9
        jg belfast_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        add rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        add rax, 10
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        add rax, 10
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp belfast_was_placed


    belfast_placement_left:

        cmp r10, 'L'
        jne belfast_placement_right

        xor rax, rax
        mov rax, r9
        sub rax, 2
        cmp rax, 0
        jl belfast_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        dec rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        dec rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        dec rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp belfast_was_placed


    belfast_placement_right:

        xor rax, rax
        mov rax, r9
        add rax, 2
        cmp rax, 9
        jg belfast_invalid_placement

        xor rax, rax
        mov rax, r8
        imul rax, 10
        add rax, r9

        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        inc rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement
        inc rax
        xor rbx, rbx
        movzx rbx, byte [r15 + rax]
        cmp rbx, '-'
        jne belfast_invalid_placement

        mov rax, r8
        imul rax, 10
        add rax, r9

        mov byte [r15 + rax], 'X'
        mov byte [r14 + rax], r13b
        inc r13
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc rax
        mov byte [r15 + rax], 'x'
        mov byte [r14 + rax], r13b
        inc r13

        jmp belfast_was_placed

    belfast_invalid_placement:
        xor rcx, rcx
    
    belfast_was_placed:
        ret       

build:

    push rbp
    mov rbp, rsp


    xor rdx, rdx
    xor rbx, rbx
    xor r15, r15

    mov r15, rdi
    mov [player_label], rsi

    mov dl, byte [empty_field]
    
    empty:

        mov byte [r15 + rbx], dl
        mov byte [r14 + rbx], 0
        mov byte [r10 + rbx], '-'

        inc rbx
        cmp rbx, 99
        jle empty

    push r13
    push r14

    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, index_msg
    xor rax, rax
    call printf

    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, r15
    call show

    mov rdi, divider
    xor rax, rax
    call printf

    shinano:

        xor r8, r8
        xor r9, r9
        xor r10, r10

        mov rdi, shinano_place
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf
    

        mov rdi, format_index
        mov rsi, x
        mov rdx, y
        xor rax, rax
        call scanf

        mov rdi, direction
        xor rax, rax
        call printf

        mov rdi, format_char
        mov rsi, dir
        xor rax, rax
        call scanf

        mov r8, [x]
        mov r9, [y]
        movzx r10, byte [dir]

        call validate_input
        cmp rcx, 0
        jne place_shinano
    
        mov rdi, wrong_character
        xor rax, rax
        call printf
        jmp shinano

        place_shinano:

            pop r14
            pop r13
            call shinano_placement
            push r13
            push r14
            cmp rcx, 0
            jne succes_shinano

            mov rdi, shinano_error
            xor rax, rax
            call printf
            jmp shinano


        succes_shinano:

            mov rdi, clear_screen
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, [player_label]
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, shinano_success
            xor rax, rax
            call printf

            mov rdi, placed_shinano
            mov rsi, 1
            mov rdx, 1
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, r15
            call show

            mov rdi, divider
            xor rax, rax
            call printf

            xor r11, r11

    yamato:

        cmp r11, 2
        jge belfast
        push r11
        sub rsp, 8

        mov rdi, yamato_place
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, format_index
        mov rsi, x
        mov rdx, y
        xor rax, rax
        call scanf

        mov rdi, direction
        xor rax, rax
        call printf

        mov rdi, format_char
        mov rsi, dir
        xor rax, rax
        call scanf

        mov r8, [x]
        mov r9, [y]
        movzx r10, byte [dir]

        call validate_input
        cmp rcx, 0
        jne place_yamato
    
        mov rdi, wrong_character
        xor rax, rax
        call printf
        add rsp, 8
        pop r11
        jmp yamato

        place_yamato:

            add rsp, 8
            pop r11
            pop r14
            pop r13
            call yamato_placement
            push r13
            push r14
            push r11
            sub rsp, 8
            cmp rcx, 0
            jne succes_yamato

            mov rdi, yamato_error
            xor rax, rax
            call printf
            add rsp, 8
            pop r11
            jmp yamato


        succes_yamato:

            mov rdi, clear_screen
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, [player_label]
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, yamato_success
            xor rax, rax
            call printf

            mov rdi, placed_yamato
            add rsp, 8
            pop r11
            inc r11

            push r11
            sub rsp, 8

            mov rsi, r11
            mov rdx, 2
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, r15
            call show

            mov rdi, divider
            xor rax, rax
            call printf

            add rsp, 8
            pop r11
            jmp yamato

    belfast:

        cmp r11, 0
        jl finished_building
        push r11
        sub rsp, 8

        mov rdi, belfast_place
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, format_index
        mov rsi, x
        mov rdx, y
        xor rax, rax
        call scanf

        mov rdi, direction
        xor rax, rax
        call printf

        mov rdi, format_char
        mov rsi, dir
        xor rax, rax
        call scanf

        mov r8, [x]
        mov r9, [y]
        movzx r10, byte [dir]

        call validate_input
        cmp rcx, 0
        jne place_belfast
    
        mov rdi, wrong_character
        xor rax, rax
        call printf
        add rsp, 8
        pop r11
        jmp belfast

        place_belfast:

            add rsp, 8
            pop r11
            pop r14
            pop r13
            call belfast_placement
            push r13
            push r14
            push r11
            sub rsp, 8
            cmp rcx, 0
            jne succes_belfast

            mov rdi, belfast_error
            xor rax, rax
            call printf
            add rsp, 8
            pop r11
            jmp belfast


        succes_belfast:

            mov rdi, clear_screen
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, [player_label]
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, belfast_success
            xor rax, rax
            call printf

            mov rdi, placed_belfast
            add rsp, 8
            pop r11
            mov rsi, 3
            sub rsi, r11
            
            push r11
            sub rsp, 8

            mov rdx, 3
            xor rax, rax
            call printf

            mov rdi, divider
            xor rax, rax
            call printf

            mov rdi, r15
            call show

            mov rdi, divider
            xor rax, rax
            call printf

            add rsp, 8
            pop r11
            dec r11
            jmp belfast



    finished_building:

    pop r14
    pop r13

    xor eax, eax
    pop rbp
    ret



    
