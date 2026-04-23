ORG 0000H

START:
        MOV  40H, #09H
        MOV  41H, #03H
        MOV  42H, #07H
        MOV  43H, #01H
        MOV  44H, #05H

        MOV  R0, #40H
        MOV  R7, #05H

        MOV  A, @R0
        MOV  R1, A
        MOV  R2, A
        INC  R0
        DEC  R7

SCAN_LOOP:
        MOV  A, @R0
        MOV  R3, A

        CLR  C
        MOV  A, R3
        SUBB A, R1
        JC   CHK_MIN
        JZ   CHK_MIN
        MOV  A, R3
        MOV  R1, A

CHK_MIN:
        MOV  A, R3
        CLR  C
        SUBB A, R2
        JNC  NEXT_ELEM
        MOV  A, R3
        MOV  R2, A

NEXT_ELEM:
        INC  R0
        DJNZ R7, SCAN_LOOP

        MOV  A, R1
        MOV  50H, A

        MOV  A, R2
        MOV  51H, A

HERE:   SJMP HERE

END