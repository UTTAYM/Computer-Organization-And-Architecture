
.MODEL SAMLL
.STACK 100H
.CODE
MAIN PROC
    MOV AH,2
    MOV CX,26
    
    MOV DL,'A'
    
    TOP:
    INT 21H
    INC DL
    LOOP TOP
    
    MOV AH,4CH
    INT 21H
    
    MAIN     ENDP
END MAIN