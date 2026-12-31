.MODEL SMALL
.STACK 100H

.CODE
MAIN PROC
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    MOV AH,2
    MOV DL,0DH
    INT 21H
    MOV DL,0AH
    INT 21H 
    
    AND BL,0DFH
    
    CMP BL,'A'
    JE VOWEL
    
    CMP BL,'E'
    JE VOWEL
    
    CMP BL,'I'
    JE VOWEL
    
    CMP BL,'O'
    JE VOWEL
    
    CMP BL,'U'
    JE VOWEL
    
    MOV DL,'N'
    JMP DISPLAY
    
    VOWEL:
    MOV DL,'Y'
    
    DISPLAY:
    MOV AH,2
    INT 21H
    
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN
    
    
 




