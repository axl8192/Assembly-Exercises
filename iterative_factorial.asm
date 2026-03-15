%include "io.inc"
section .text
global CMAIN

CMAIN:
    GET_DEC 4, edx
    
    pusha
    push edx
    call Factorial
    add esp, 4
    
    PRINT_DEC 4,eax
    popa
    
    xor eax, eax
    ret
    
Factorial:
    mov eax, 1
    mov ecx, 1
    .loop:
        inc ecx
        mul ecx
        cmp ecx, [esp+4]
        jne .loop
    
    ret
    