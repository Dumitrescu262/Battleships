global game

extern show
extern printf
extern getchar

section .rodata

    miss db "You have missed!", 10, 0
    ships_to_go db "You have %lld more ships to go!", 10, 0
    board_message db "This is your board ", 10, 0

    hit_shinano db "You have hit a Shinano ship!", 10, 0
    destroy_shinano db "You have destroyed a Shinano ship!", 10, 0
    hit_yamato db "You have hit a Yamato ship!", 10, 0
    destroy_yamato db "You have destroyed a Yamato ship!", 10, 0
    hit_belfast db "You have hit a Belfast ship!", 10, 0
    destroy_belfast db "You have destroyed a Belfast ship!", 10, 0

    end_turn db "Press ENTER to end your turn...", 10, 0
    see_board db "Press ENTER to see your board...", 10, 0
    clear_screen db 27, "[2J", 27, "[3J", 27, "[H", 0

    divider db '----------------------------------------------------------------------------------------------', 10, 0

    player1_victory db "PLAYER 1 HAS WON!", 10, 0
    player2_victory db "PLAYER 2 HAS WON!", 10, 0

    player1 db "PLAYER 1", 10, 0
    player2 db "PLAYER 2", 10, 0


section .text

game:

    push rbp
    mov rbp, rsp

    push rdi
    push rsi


    player1_turn:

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

        pop rsi
        pop rdi

        call show

        push rsi
        push rdi







        cmp r13, 0
        jle player1_vict

        mov rdi, end_turn
        xor rax, rax
        call printf

        call getchar

        jmp player2_turn

    player2_turn:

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

        pop rsi
        pop rdi

        call show

        push rdi
        push rsi




        cmp r12, 0
        jle player2_vict

        mov rdi, end_turn
        xor rax, rax
        call printf

        call getchar

        jmp player1_turn


    player1_vict:

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player1_victory
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

        jmp finish_game


    player2_vict:

        mov rdi, divider
        xor rax, rax
        call printf

        mov rdi, player2_victory
        xor rax, rax
        call printf

        mov rdi, divider
        xor rax, rax
        call printf

    finish_game:


    pop rbp
    ret