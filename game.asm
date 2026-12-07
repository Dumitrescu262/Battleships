global game

extern show
extern printf
extern scanf
extern getchar

section .rodata

    miss db "You have missed!", 10, 0

    hit_shinano db "You have hit a Shinano ship!", 10, 0
    destroy_shinano db "You have destroyed a Shinano ship!", 10, 0
    hit_yamato db "You have hit a Yamato ship!", 10, 0
    destroy_yamato db "You have destroyed a Yamato ship!", 10, 0
    hit_belfast db "You have hit a Belfast ship!", 10, 0
    destroy_belfast db "You have destroyed a Belfast ship!", 10, 0

    end_turn db "Press ENTER to end your turn...", 10, 0
    see_board db "Press ENTER to see the boards...", 10, 0
    retry db "Press ENTER to retry...", 10, 0
    clear_screen db 27, "[2J", 27, "[3J", 27, "[H", 0

    divider db '----------------------------------------------------------------------------------------------', 10, 0

    player1_victory db "PLAYER 1 HAS WON!", 10, 0
    player2_victory db "PLAYER 2 HAS WON!", 10, 0

    player1 db "PLAYER 1", 10, 0
    player2 db "PLAYER 2", 10, 0


    shot_same db "This tile has already been shot! Try again!", 10, 0
    shot_input db "%ld %ld", 0
    shot_message db "Aim and shoot!", 10, 0
    shot_invalid db "Invalid input, try again!", 10, 0

    your_grid db "Your board", 10, 0
    opponent_grid db "The opponent's board", 10, 0

    count db "%ld/6 ships destroyed!", 10, 0

section .data

    x dq 0
    y dq 0


section .text


validate_input_shot:

    mov r15, 1

    cmp r8, 0
    jl not_valid_input_shot

    cmp r8, 9
    jg not_valid_input_shot

    cmp r9, 0
    jl not_valid_input_shot

    cmp r9, 9
    jg not_valid_input_shot

    jmp valid_input_shot

    not_valid_input_shot:
        xor r15, r15
        
    valid_input_shot:
        ret


game:

    push rbp
    mov rbp, rsp


    player1_turn:

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, see_board
        xor rax, rax
        call printf

        call getchar

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, your_grid
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        push r10
        push r11

        call show

        pop r11
        pop r10

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, opponent_grid
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi    

        push rdi
        push r10
        push r11
        sub rsp, 8

        mov rdi, r11
        call show

        add rsp, 8
        pop r11
        pop r10
        pop rdi

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11


        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, count
        mov rsi, 6
        sub rsi, r13
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, shot_message
        xor rax, rax
        call printf

        mov rdi, shot_input
        mov rsi, x
        mov rdx, y
        xor rax, rax
        call scanf

        call getchar

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        mov r8, [x]
        mov r9, [y]

        call validate_input_shot
        cmp r15, 0
        jne valid_player1

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, shot_invalid
        xor rax, rax
        call printf

        mov rdi, retry
        xor rax, rax
        call printf

        call getchar

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        jmp player1_turn



        valid_player1:

            xor rax, rax
            mov rax, r8
            imul rax, 10
            add rax, r9


            xor rbx, rbx
            mov bl, byte [rcx + rax]
            cmp bl, 0
            jge shoot_function_player1

            push rdi
            push rsi
            push rdx
            push rcx
            push r10
            push r11

            mov rdi, shot_same
            xor rax, rax
            call printf

            mov rdi, retry
            xor rax, rax
            call printf

            call getchar

            pop r11
            pop r10
            pop rcx
            pop rdx
            pop rsi
            pop rdi

            jmp player1_turn


            shoot_function_player1:

                xor r8, r8
                xor r9, r9
                mov r8b, byte [rsi + rax]
                cmp r8b, '-'
                jne player1_hit_ship

                mov byte [rcx + rax], -100
                mov byte [r11 + rax], 'o'

                push rdi
                push rsi
                push rdx
                push rcx
                push r10
                push r11

                mov rdi, miss
                xor rax, rax
                call printf

                pop r11
                pop r10
                pop rcx
                pop rdx
                pop rsi
                pop rdi

                jmp end_shoot_function_player1


                player1_hit_ship:

                    mov r9b, byte [rcx + rax]
                    and r9, 1
                    cmp r9, 0
                    je missed_head_player1
                    dec r13

                    hit_head_player1:

                    mov r9b, byte [rcx + rax]
                    cmp r9, 1
                    jne try2

                    mov byte [rsi + rax], '-'
                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r11 + rax], 'X'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_shinano
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try1_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -2
                        je try1_change
                        cmp r9b, 2
                        jne try1_loop_inc

                        mov byte [rcx + r8], 0

                        try1_change:
                        mov byte [rsi + r8], '-'

                        try1_loop_inc:

                        inc r8
                        jmp try1_loop


                    try2:

                    cmp r9, 3
                    jne try3

                    mov byte [rsi + rax], '-'
                    mov byte [r11 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try2_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -4
                        je try2_change
                        cmp r9b, 4
                        jne try2_loop_inc

                        mov byte [rcx + r8], 0

                        try2_change:
                        mov byte [rsi + r8], '-'

                        try2_loop_inc:

                        inc r8
                        jmp try2_loop


                    try3:

                    cmp r9, 5
                    jne try4

                    mov byte [rsi + rax], '-'
                    mov byte [r11 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try3_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -6
                        je try3_change
                        cmp r9b, 6
                        jne try3_loop_inc

                        mov byte [rcx + r8], 0

                        try3_change:
                        mov byte [rsi + r8], '-'

                        try3_loop_inc:

                        inc r8
                        jmp try3_loop


                    try4:

                    cmp r9, 7
                    jne try5

                    mov byte [rsi + rax], '-'
                    mov byte [r11 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try4_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -8
                        je try4_change
                        cmp r9b, 8
                        jne try4_loop_inc

                        mov byte [rcx + r8], 0

                        try4_change:
                        mov byte [rsi + r8], '-'

                        try4_loop_inc:

                        inc r8
                        jmp try4_loop

                    try5:

                    cmp r9, 9
                    jne try6

                    mov byte [rsi + rax], '-'
                    mov byte [r11 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try5_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -10
                        je try5_change
                        cmp r9b, 10
                        jne try5_loop_inc

                        mov byte [rcx + r8], 0

                        try5_change:
                        mov byte [rsi + r8], '-'

                        try5_loop_inc:

                        inc r8
                        jmp try5_loop

                    try6:

                    mov byte [rsi + rax], '-'
                    mov byte [r11 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try6_loop:

                        cmp r8, 100
                        jge end_shoot_function_player1

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -12
                        je try6_change
                        cmp r9b, 12
                        jne try6_loop_inc

                        mov byte [rcx + r8], 0

                        try6_change:
                        mov byte [rsi + r8], '-'

                        try6_loop_inc:

                        inc r8
                        jmp try6_loop


                missed_head_player1:

                    mov r9b, byte [rcx + rax]
                    cmp r9b, 2
                    jne yamato_player1

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r11 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_shinano
                    xor rax, rax
                    call printf
                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi


                    jmp end_shoot_function_player1


                    yamato_player1:

                    cmp r9b, 7
                    jg belfast_player1

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r11 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi


                    jmp end_shoot_function_player1


                    belfast_player1:

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r11 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi



            end_shoot_function_player1:

            cmp r13, 0
            jle player1_vict

            push rdi
            push rsi
            push rdx
            push rcx
            push r10
            push r11

            mov rdi, count
            mov rsi, 6
            sub rsi, r13
            xor rax, rax
            call printf

            mov rdi, end_turn
            xor rax, rax
            call printf

            call getchar

            pop r11
            pop r10
            pop rcx
            pop rdx
            pop rsi
            pop rdi

            jmp player2_turn

    player2_turn:

        xchg rdi, rsi
        xchg rdx, rcx


    player2_retry:

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, see_board
        xor rax, rax
        call printf

        call getchar

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, your_grid
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        push r10
        push r11

        call show

        pop r11
        pop r10


        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, opponent_grid
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        push rdi
        push r10
        push r11
        sub rsp, 8

        mov rdi, r10
        call show

        add rsp, 8
        pop r11
        pop r10
        pop rdi

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, count
        mov rsi, 6
        sub rsi, r12
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, shot_message
        xor rax, rax
        call printf

        mov rdi, shot_input
        mov rsi, x
        mov rdx, y
        xor rax, rax
        call scanf

        call getchar

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        mov r8, [x]
        mov r9, [y]

        call validate_input_shot
        cmp r15, 0
        jne valid_player2

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, shot_invalid
        xor rax, rax
        call printf

        mov rdi, retry
        xor rax, rax
        call printf

        call getchar

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        jmp player2_retry


        valid_player2:

            xor rax, rax
            mov rax, r8
            imul rax, 10
            add rax, r9


            xor rbx, rbx
            mov bl, byte [rcx + rax]
            cmp bl, 0
            jge shoot_function_player2

            push rdi
            push rsi
            push rdx
            push rcx
            push r10
            push r11

            mov rdi, shot_same
            xor rax, rax
            call printf

            mov rdi, retry
            xor rax, rax
            call printf

            call getchar

            pop r11
            pop r10
            pop rcx
            pop rdx
            pop rsi
            pop rdi

            jmp player2_retry


            shoot_function_player2:

                xor r8, r8
                xor r9, r9
                mov r8b, byte [rsi + rax]
                cmp r8b, '-'
                jne player2_hit_ship

                mov byte [rcx + rax], -100
                mov byte [r10 + rax], 'o'

                push rdi
                push rsi
                push rdx
                push rcx
                push r10
                push r11

                mov rdi, miss
                xor rax, rax
                call printf

                pop r11
                pop r10
                pop rcx
                pop rdx
                pop rsi
                pop rdi

                jmp end_shoot_function_player2


                player2_hit_ship:

                    mov r9b, byte [rcx + rax]
                    and r9, 1
                    cmp r9, 0
                    je missed_head_player2
                    dec r12

                    hit_head_player2:

                    mov r9b, byte [rcx + rax]
                    cmp r9, 1
                    jne try22

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_shinano
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try12_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -2
                        je try12_change
                        cmp r9b, 2
                        jne try12_loop_inc

                        mov byte [rcx + r8], 0

                        try12_change:
                        mov byte [rsi + r8], '-'

                        try12_loop_inc:

                        inc r8
                        jmp try12_loop


                    try22:

                    cmp r9, 3
                    jne try32

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try22_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -4
                        je try22_change
                        cmp r9b, 4
                        jne try22_loop_inc

                        mov byte [rcx + r8], 0

                        try22_change:
                        mov byte [rsi + r8], '-'

                        try22_loop_inc:

                        inc r8
                        jmp try22_loop


                    try32:

                    cmp r9, 5
                    jne try42

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try32_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -6
                        je try32_change
                        cmp r9b, 6
                        jne try32_loop_inc

                        mov byte [rcx + r8], 0

                        try32_change:
                        mov byte [rsi + r8], '-'

                        try32_loop_inc:

                        inc r8
                        jmp try32_loop


                    try42:

                    cmp r9, 7
                    jne try52

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try42_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -8
                        je try42_change
                        cmp r9b, 8
                        jne try42_loop_inc

                        mov byte [rcx + r8], 0

                        try42_change:
                        mov byte [rsi + r8], '-'

                        try42_loop_inc:

                        inc r8
                        jmp try42_loop

                    try52:

                    cmp r9, 9
                    jne try62

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try52_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -10
                        je try52_change
                        cmp r9b, 10
                        jne try52_loop_inc

                        mov byte [rcx + r8], 0

                        try52_change:
                        mov byte [rsi + r8], '-'

                        try52_loop_inc:

                        inc r8
                        jmp try52_loop

                    try62:

                    mov byte [rsi + rax], '-'
                    mov byte [r10 + rax], 'X'
                    neg r9
                    mov byte [rcx + rax], r9b

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, destroy_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi

                    xor r8, r8

                    try62_loop:

                        cmp r8, 100
                        jge end_shoot_function_player2

                        xor r9, r9
                        mov r9b, byte [rcx + r8]
                        cmp r9b, -12
                        je try62_change
                        cmp r9b, 12
                        jne try62_loop_inc

                        mov byte [rcx + r8], 0

                        try62_change:
                        mov byte [rsi + r8], '-'

                        try62_loop_inc:

                        inc r8
                        jmp try62_loop


                missed_head_player2:

                    mov r9b, byte [rcx + rax]
                    cmp r9b, 2
                    jne yamato_player2

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r10 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_shinano
                    xor rax, rax
                    call printf
                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi


                    jmp end_shoot_function_player2


                    yamato_player2:

                    cmp r9b, 7
                    jg belfast_player2

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r10 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_yamato
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi


                    jmp end_shoot_function_player2


                    belfast_player2:

                    neg r9
                    mov byte [rcx + rax], r9b
                    mov byte [r10 + rax], 'x'

                    push rdi
                    push rsi
                    push rdx
                    push rcx
                    push r10
                    push r11

                    mov rdi, hit_belfast
                    xor rax, rax
                    call printf

                    pop r11
                    pop r10
                    pop rcx
                    pop rdx
                    pop rsi
                    pop rdi



            end_shoot_function_player2:

            cmp r12, 0
            jle player2_vict

            push rdi
            push rsi
            push rdx
            push rcx
            push r10
            push r11

            mov rdi, count
            mov rsi, 6
            sub rsi, r12
            xor rax, rax
            call printf

            mov rdi, end_turn
            xor rax, rax
            call printf

            call getchar

            pop r11
            pop r10
            pop rcx
            pop rdx
            pop rsi
            pop rdi

            xchg rdi, rsi
            xchg rdx, rcx

            jmp player1_turn


    player1_vict:

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1_victory
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

        jmp finish_game


    player2_vict:

        push rdi
        push rsi
        push rdx
        push rcx
        push r10
        push r11

        mov rdi, clear_screen
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2_victory
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        pop r11
        pop r10
        pop rcx
        pop rdx
        pop rsi
        pop rdi

    finish_game:


    pop rbp
    ret