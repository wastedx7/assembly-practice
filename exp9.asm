ORG 0000H

START:
        MOV  TMOD, #20H
        MOV  TH1,  #0FDH
        MOV  TL1,  #0FDH
        MOV  SCON, #50H
        SETB TR1

        MOV  A, #'H'
        ACALL SEND_CHAR

        MOV  A, #'E'
        ACALL SEND_CHAR

        MOV  A, #'L'
        ACALL SEND_CHAR

        MOV  A, #'L'
        ACALL SEND_CHAR

        MOV  A, #'O'
        ACALL SEND_CHAR

        MOV  A, #0DH
        ACALL SEND_CHAR

        MOV  A, #0AH
        ACALL SEND_CHAR

HERE:   SJMP HERE

SEND_CHAR:
        MOV  SBUF, A
WAIT_TI:
        JNB  TI, WAIT_TI
        CLR  TI
        RET

END