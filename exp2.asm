.MODEL SMALL
.STACK 100H

.DATA
    NUM   DB 0B5H       ; 10110101b
    ONES  DB ?
    ZEROS DB ?

    MSG1 DB 13,10,'ONES = $'
    MSG2 DB 13,10,'ZEROS = $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, NUM
    MOV CX, 8
    MOV BL, 0          ; count of 1s
    MOV BH, 0          ; count of 0s

COUNT_LOOP:
    SHL AL, 1
    JC  BIT_IS_ONE
    INC BH
    JMP NEXT_BIT

BIT_IS_ONE:
    INC BL

NEXT_BIT:
    LOOP COUNT_LOOP

    MOV ONES,  BL
    MOV ZEROS, BH

    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    MOV AL, ONES
    CALL PRINT_BYTE

    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    MOV AL, ZEROS
    CALL PRINT_BYTE

    MOV AH, 4CH
    INT 21H
MAIN ENDP

PRINT_BYTE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    XOR AH, AH         ; AX = value
    MOV BX, 10
    MOV CX, 0

CONVERT:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE CONVERT

PRINT:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP PRINT

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_BYTE ENDP

END MAIN