;----------------------------------------------
; Ejemplo de uso (lo que iría en el input):
; 3
; pepe
; ana
; bananab
;----------------------------------------------

%include "io.inc"

section .bss
string resb 1000

section .text
global CMAIN
CMAIN:
    mov ebp, esp; for correct debugging (XD)
    GET_DEC 4, ecx ; cantidad de strings
    GET_STRING string, 1000 ; para saltar la linea
    
    .main_loop:
        GET_STRING string, 1000
        push ecx ; para recordar el valor de ecx
        call is_palindromo
        pop ecx
        dec ecx
        jnz .main_loop  
    
    xor eax, eax
    ret
    
is_palindromo:
    
    ; meter la posicion del ultimo caracter del string (+ 1) en ebx
    mov ebx, string
    .l1:
        add ebx, 1
        
        ; break si es el carracter nulo
        mov ecx, [ebx]
        cmp ecx, 0
        je .break_l1
        
        ; break si es el salto de linea
        cmp ecx, 10
        je .break_l1
        
        jmp .l1
    .break_l1:
    
    ; iterar con los dos indices, y break si se detecta una no_palindromicidad
    mov eax, string
    sub eax, 1
    .l2:
        inc eax
        dec ebx
        mov cl, [ebx]
        cmp cl, [eax]
        jne .not_palindromo
        cmp eax, ebx
        jg .yes_palindromo
        jmp .l2
        
    .yes_palindromo:
        PRINT_STRING "YES"
        NEWLINE
        ret
    .not_palindromo:
        PRINT_STRING "NO"
        NEWLINE
        ret
