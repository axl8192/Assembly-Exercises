%include "io.inc"
section .text
global CMAIN

array_count: dd 5
array: dd 2,7,8,9,3

CMAIN:
    mov ecx, 0
    
    L1:
        mov eax, [array + 4*ecx]
        and eax, 0b1
        PRINT_DEC 1,eax
        inc ecx
        cmp ecx, [array_count]
        jne L1
    
    ret