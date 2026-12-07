global main

extern show
extern build
extern game
extern printf
extern getchar

section .rodata

    end_turn db "Press ENTER to end your turn...", 10, 0
    clear_screen db 27, "[2J", 27, "[3J", 27, "[H", 0

    divider db '----------------------------------------------------------------------------------------------', 10, 0
    welcome db "Welcome to Battleships! Let's start by building the boards!", 10, 0
    head_message db "You have to place one Shinano ship, two Yamato ships and three Belfast ships!", 10
                 db "The tile you choose will be the ship's head! The indexes are numbered 0 through 9!", 10, 0
    player1_turn db "PLAYER 1", 10, 0
    player2_turn db "PLAYER 2", 10, 0

section .bss
    grid1 resb 100
    grid2 resb 100

    helper1 resb 100
    helper2 resb 100

    hit_board1 resb 100
    hit_board2 resb 100


section .text

main:

    push rbp
    mov rbp, rsp


    mov rdi, clear_screen
    xor rax, rax
    call printf

    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, welcome
    xor rax, rax
    call printf

    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, head_message
    xor rax, rax
    call printf

    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, player1_turn
    xor rax, rax
    call printf

    mov r14, helper1
    mov r13, 1
    xor rdi, rdi
    lea rdi, grid1
    mov rsi, player1_turn
    mov r10, hit_board1
    call build

    call getchar

    mov rdi, end_turn
    xor rax, rax
    call printf

    call getchar

    mov rdi, clear_screen
    xor rax, rax
    call printf


    mov rdi, divider
    xor rax, rax
    call printf

    mov rdi, player2_turn
    xor rax, rax
    call printf

    mov r14, helper2
    mov r13, 1
    xor rdi, rdi
    lea rdi, grid2
    mov rsi, player2_turn
    mov r10, hit_board2
    call build

    call getchar

    mov rdi, end_turn
    xor rax, rax
    call printf

    call getchar


    mov rdi, clear_screen
    xor rax, rax
    call printf

    mov rdi, grid1
    mov rsi, grid2
    mov rdx, helper1
    mov rcx, helper2
    mov r12, 6
    mov r13, 6
    xor r14, r14
    mov r10, hit_board1
    mov r11, hit_board2
    call game
    
    xor rax, rax
    pop rbp
    ret

