%include "io.inc"
section .text
global CMAIN

CMAIN:
    mov ebp, esp; for correct debugging
    
    mov al, 130
    mov bl, 130
    add al, bl
    
    ret
    
get_array_length: ; Asume que el array termina donde esta el cero...
    mov eax, [esp+4]
    mov ecx, 0
    
    .loop:
        mov edx, [eax]
        cmp edx, 0
        je .end_loop
        add eax, 4
        add ecx, 1
        jmp .loop
    .end_loop:
    
    mov [esp+40], ecx ; 4 bytes de push eip + 4 de push array + 32 de pusha
    ret