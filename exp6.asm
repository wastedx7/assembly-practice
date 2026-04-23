ORG 0000H

START:
        MOV  R0, #50H
        MOV  R1, #10H

        MOV  A, R0
        ADD  A, R1
        MOV  30H, A

        MOV  A, R0
        CLR  C
        SUBB A, R1
        MOV  31H, A

        MOV  A, R0
        MOV  B, R1
        MUL  AB
        MOV  32H, A
        MOV  33H, B

        MOV  A, R0
        MOV  B, R1

        MOV  A, B
        CJNE A, #00H, DIV_OK
        SJMP HERE

DIV_OK:
        MOV  A, R0
        MOV  B, R1
        DIV  AB
        MOV  34H, A
        MOV  35H, B

HERE:   SJMP HERE

END