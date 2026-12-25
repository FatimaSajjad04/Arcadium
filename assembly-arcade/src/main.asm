; filepath: e:\assembly-arcade\src\main.asm
INCLUDE Irvine32.inc

maze_start PROTO STDCALL
snake_start PROTO STDCALL
hangman_start PROTO STDCALL
tictactoe_start PROTO STDCALL

.data
titleMsg BYTE "Assembly Mini Arcade",0
menuMsg  BYTE "1. Snake",0dh,0ah,
              "2. Maze",0dh,0ah,
              "3. Hangman",0dh,0ah,
              "4. Tic-Tac-Toe",0dh,0ah,
              "Q. Quit",0
promptMsg BYTE "Select an option: ",0
badMsg    BYTE "Invalid choice.",0
byeMsg    BYTE "Goodbye!",0

.code
main PROC
MenuLoop:
    call Clrscr

    mov edx, OFFSET titleMsg
    call WriteString
    call Crlf
    call Crlf

    mov edx, OFFSET menuMsg
    call WriteString
    call Crlf

    mov edx, OFFSET promptMsg
    call WriteString
    call ReadChar
    call Crlf

    cmp al, '1'
    je StartSnake
    cmp al, '2'
    je StartMaze
    cmp al, '3'
    je StartHangman
    cmp al, '4'
    je StartTicTac
    cmp al, 'q'
    je QuitApp
    cmp al, 'Q'
    je QuitApp

    mov edx, OFFSET badMsg
    call WriteString
    call Crlf
    call WaitMsg
    jmp MenuLoop

StartSnake:
    call snake_start
    jmp MenuLoop

StartMaze:
    call maze_start
    jmp MenuLoop

StartHangman:
    call hangman_start
    jmp MenuLoop

StartTicTac:
    call tictactoe_start
    jmp MenuLoop

QuitApp:
    call Clrscr
    mov edx, OFFSET byeMsg
    call WriteString
    call Crlf
    exit
main ENDP

END main