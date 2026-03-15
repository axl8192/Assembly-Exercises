%include "io.inc"
section .text
global CMAIN

CMAIN:
    mov ebp, esp; for correct debugging
    GET_DEC 4, eax
    
    pusha
    push eax
    call Factorial
    add esp, 4
    
    PRINT_DEC 4, eax
    popa
    
    xor eax, eax
    ret

Factorial:
    
    ;Caso base
    mov edx, [esp+4]
    cmp edx, 1
    jle .ONE
    
    ;Llamada recursiva
    mov eax, [esp+4]
    sub eax, 1
    push eax
    call Factorial
    add esp, 4
    
    mov edx, [esp+4]
    mul edx
    jmp .END
    
    .ONE:
        mov eax, 1
    
    .END:
        ret