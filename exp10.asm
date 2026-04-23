RS      BIT  P3.0
RW      BIT  P3.1
EN      BIT  P3.2

        ORG  00H

START:
        ACALL LCD_INIT

        MOV  A, #80H
        ACALL LCD_CMD

        MOV  A, #'H'
        ACALL LCD_DATA
        MOV  A, #'E'
        ACALL LCD_DATA
        MOV  A, #'L'
        ACALL LCD_DATA
        MOV  A, #'L'
        ACALL LCD_DATA
        MOV  A, #'O'
        ACALL LCD_DATA
        MOV  A, #' '
        ACALL LCD_DATA
        MOV  A, #'W'
        ACALL LCD_DATA
        MOV  A, #'O'
        ACALL LCD_DATA
        MOV  A, #'R'
        ACALL LCD_DATA
        MOV  A, #'L'
        ACALL LCD_DATA
        MOV  A, #'D'
        ACALL LCD_DATA

        MOV  A, #0C0H
        ACALL LCD_CMD

        MOV  A, #'8'
        ACALL LCD_DATA
        MOV  A, #'0'
        ACALL LCD_DATA
        MOV  A, #'5'
        ACALL LCD_DATA
        MOV  A, #'1'
        ACALL LCD_DATA
        MOV  A, #' '
        ACALL LCD_DATA
        MOV  A, #'M'
        ACALL LCD_DATA
        MOV  A, #'C'
        ACALL LCD_DATA
        MOV  A, #'U'
        ACALL LCD_DATA

HERE:   SJMP HERE

LCD_INIT:
        MOV  A, #38H
        ACALL LCD_CMD
        MOV  A, #0EH
        ACALL LCD_CMD
        MOV  A, #01H
        ACALL LCD_CMD
        MOV  A, #06H
        ACALL LCD_CMD
        RET

LCD_CMD:
        MOV  P2, A
        CLR  RS
        CLR  RW
        SETB EN
        ACALL DELAY
        CLR  EN
        ACALL DELAY
        RET

LCD_DATA:
        MOV  P2, A
        SETB RS
        CLR  RW
        SETB EN
        ACALL DELAY
        CLR  EN
        ACALL DELAY
        RET

DELAY:
        MOV  R6, #0FFH
D_OUT:  MOV  R5, #0FFH
D_IN:   DJNZ R5, D_IN
        DJNZ R6, D_OUT
        RET

END