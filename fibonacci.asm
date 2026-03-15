%include "io.inc"
section .text
global CMAIN

CMAIN:
    mov ebp, esp
    
    GET_DEC 4, eax
    push eax ; n [esp]
    
    PRINT_STRING "El "
    PRINT_DEC 4,eax
    PRINT_STRING "-esimo numero de Fibonnaci es: "
    
    cmp eax, 2
    jle BASE_CASES
    
    mov eax, 1
    mov ebx, 1
    
    mov ecx, 2
    
    L1:
        mov edx, ebx
        add ebx, eax
        mov eax, edx
        
        inc ecx    
        cmp ecx, [esp]
        je P
        jmp L1
    
    P:
        PRINT_DEC 4, ebx
        jmp END
    BASE_CASES:
        PRINT_DEC 4, 1
        jmp END
    END:
        mov esp, ebp
        ret