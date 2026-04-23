.MODEL SMALL
.STACK 100H

.DATA
    NUM1 DW 0005H       ; First operand  = 4
    NUM2 DW 0004H       ; Second operand = 5

    SUM  DW ?
    DIFF DW ?
    PROD DW ?
    QUOT DW ?
    REMA DW ?

    MSG1 DB 13,10,'SUM = $'
    MSG2 DB 13,10,'DIFF = $'
    MSG3 DB 13,10,'PROD = $'
    MSG4 DB 13,10,'QUOT = $'
    MSG5 DB 13,10,'REMA = $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; -------- ADDITION --------
    MOV AX, NUM1
    ADD AX, NUM2
    MOV SUM, AX

    ; -------- SUBTRACTION --------
    MOV AX, NUM1
    SUB AX, NUM2
    MOV DIFF, AX

    ; -------- MULTIPLICATION --------
    MOV AX, NUM1
    MOV BX, NUM2
    MUL BX
    MOV PROD, AX

    ; -------- DIVISION --------
    MOV AX, NUM1
    XOR DX, DX
    MOV BX, NUM2
    DIV BX
    MOV QUOT, AX
    MOV REMA, DX

    ; -------- PRINT RESULTS --------
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H
    MOV AX, SUM
    CALL PRINT_NUM

    LEA DX, MSG2
    MOV AH, 09H
    INT 21H
    MOV AX, DIFF
    CALL PRINT_NUM

    LEA DX, MSG3
    MOV AH, 09H
    INT 21H
    MOV AX, PROD
    CALL PRINT_NUM

    LEA DX, MSG4
    MOV AH, 09H
    INT 21H
    MOV AX, QUOT
    CALL PRINT_NUM

    LEA DX, MSG5
    MOV AH, 09H
    INT 21H
    MOV AX, REMA
    CALL PRINT_NUM

    MOV AH, 4CH
    INT 21H
MAIN ENDP

; -------- PROCEDURE TO PRINT AX (DECIMAL) --------
PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10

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
PRINT_NUM ENDP

END MAIN