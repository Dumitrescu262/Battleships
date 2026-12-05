global main

extern show
extern build
extern printf
extern getchar

section .rodata

    end_turn db "Press ENTER to end your turn...", 10, 0
    clear_screen db 27, "[2J", 27, "[3J", 27, "[H", 0

    divider db '----------------------------------------------------------------------------------------------', 10, 0
    welcome db "Welcome to Battleships! First, let's start by building the boards!", 10, 0
    head_message db "You have to place one Shinano ship, two Yamato ships and three Belfast ships!", 10
                 db "The tile you choose will be the ship's head! The indexes are numbered 0 through 9!", 10, 0
    player1_turn db "PLAYER 1", 10, 0
    player2_turn db "PLAYER 2", 10, 0

section .bss
    grid1 resb 100
    grid2 resb 100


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

    xor rdi, rdi
    lea rdi, grid1
    mov rsi, player1_turn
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

    xor rdi, rdi
    lea rdi, grid2
    mov rsi, player2_turn
    call build

    call getchar

    mov rdi, end_turn
    xor rax, rax
    call printf

    call getchar

    mov rdi, clear_screen
    xor rax, rax
    call printf
    
    xor rax, rax
    pop rbp
    ret

