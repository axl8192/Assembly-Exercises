%include "io.inc"
section .text
global CMAIN

CMAIN:
    GET_DEC 4, eax
    PRINT_STRING "El numero "
    PRINT_DEC 4, eax
    
    cmp eax, 2
    jl NADA
    
    mov ecx, 2
    L1:
        cmp ecx, eax
        je PRIMO
         
        push eax
        
            mov edx, 0
            div ecx
            cmp edx, 0
            je NO_PRIMO
        
        pop eax
        
        inc ecx
        jmp L1
    
    NADA:
        PRINT_STRING " no es nada, deja de inflar..."
        jmp END
    
    NO_PRIMO:
        PRINT_STRING " no es primo, es divisible entre "
        PRINT_DEC 4, ecx
        pop eax
        jmp END
    PRIMO:
        PRINT_STRING " es primo."
        jmp END
    
    END:
        ret