.MODEL SMALL
.STACK 100H

.CODE

MAIN PROC
    MOV AH,1
    INT 21H
    
    MOV BL,AL
    
    CON1:
    CMP BL,'A'
    JL END_IF
    JMP CON2
    
    CON2:
    CMP BL,'Z'
    JG END_IF
    JMP DISPLAY
    
    DISPLAY:
    MOV AH,2
    MOV DL,BL
    INT 21H
    
    END_IF:
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN