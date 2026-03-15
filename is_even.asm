%include "io.inc"

section .text

global CMAIN

input_count: dd 2

CMAIN:
    mov ecx, [input_count]
    LP:
        GET_DEC 4, eax
        PRINT_STRING "El numero "
        PRINT_DEC 1, eax
        PRINT_STRING " es "
        
        and eax, 0b1
        cmp eax, 0
        je PAR
        
        IMPAR:
            PRINT_STRING "impar."
            jmp END
        PAR:
            PRINT_STRING "par."
        END:
            NEWLINE
            dec ecx
            jnz LP
        
    ret