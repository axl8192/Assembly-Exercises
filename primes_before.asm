%include "io.inc"
section .text
global CMAIN

CMAIN:
    mov ebp, esp; for correct debugging
    
    GET_DEC 4, ebx
    PRINT_STRING "Los primos hasta "
    PRINT_DEC 4, ebx
    PRINT_STRING " son: "
    
    mov ebp, esp
    
    mov ecx, 0
    push ecx  ;Numero de primos hasta ahora [esp+8]
    push ebx  ;Numero maximo a comprobar [esp+4]
    mov eax, 1
    push eax  ;Numero actualmente comprobando [esp]
    
    L1:
        mov eax, [esp]
        inc eax
        mov [esp], eax
    
        mov eax, [esp]
        mov ebx, [esp+4]
        cmp eax, ebx
        jg END
        
        mov ecx, 2
        L2:
            cmp ecx, eax
            je PRIMO
            
            push eax
                mov edx, 0
                div ecx
                cmp edx, 0
            pop eax
            je L1
            
            inc ecx
            jmp L2
        
        PRIMO:
            mov eax, [esp+8]
            inc eax
            mov [esp+8], eax
            PRINT_DEC 4, ecx
            PRINT_STRING ", "
            jmp L1
            
    END:
        NEWLINE
        PRINT_STRING "En total hay: "
        PRINT_DEC 4, [esp+8]
        PRINT_STRING "."
        mov esp, ebp
        ret