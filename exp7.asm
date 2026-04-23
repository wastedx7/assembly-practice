ORG 0000H

START:
        MOV  R0, #0CH
        MOV  R1, #08H
        MOV  A, R0
        MOV  R4, A
        MOV  A, R1
        MOV  R5, A

GCD_LOOP:
        MOV  A, R0
        CLR  C
        SUBB A, R1
        JZ   GCD_DONE
        JC   DO_SWAP
        MOV  R0, A
        SJMP GCD_LOOP

DO_SWAP:
        MOV  A, R0
        MOV  R2, A
        MOV  A, R1
        MOV  R0, A
        MOV  A, R2
        MOV  R1, A
        SJMP GCD_LOOP

GCD_DONE:
        MOV  A, R0
        MOV  30H, A

        MOV  A, R4
        MOV  B, R5
        MUL  AB

        MOV  R6, A
        MOV  R7, B

        MOV  B, 30H
        MOV  A, R6
        DIV  AB
        MOV  31H, A

HERE:   SJMP HERE

END