%include "io.inc"

section .data
array dd 20,-1,3,7,11, 0 ; el 0 marca el final del array, y no se considera parte de este (hack, pero me da flojera hacerlo mas bonito...)

section .text
global CMAIN

CMAIN:
    mov ebp, esp; for correct debugging
    
    ; Solve the real problem
    sub esp, 4 ;espacio reservado para el valor de retorno
    pusha
    push array
    call max_non_decreasing_distance
    add esp, 4
    popa
    
    PRINT_DEC 4, [esp]
    
    ; End
    add esp, 4
    xor eax, eax
    ret

max_non_decreasing_distance:
    push ebp
    mov ebp, esp
    
    mov eax, 0 ; máxima distancia entre elementos que cumplan la propiedad (eax)
    mov ebx, [esp + 8] ; direccion del array (iterador del primer bucle, ebx)
    .loop1:
    
        ; break si se acabó el array
        mov edi, [ebx]
        cmp edi, 0
        je .l1_break
        
        ; preparar el iterador del segundo bucle (ecx), y el valor al que esta apuntando el iterador del primer bucle (edx)
        mov ecx, ebx
        add ecx, 4
        mov edx, [ebx]
        
        .loop2:
            
            ; break si se acabó el array
            mov edi, [ecx]
            cmp edi, 0
            je .l2_break
            
            ; si no cumple la condicion, 
            cmp edx, [ecx]
            jg .l2_continue
            
            ; if a<=b and delta > max, change max
            mov esi, ecx
            sub esi, ebx
            cmp esi, eax
            jl .l2_continue
            mov eax, esi
            
            .l2_continue:
            add ecx, 4
            jmp .loop2
            .l2_break:
        
        add ebx, 4
        jmp .loop1
        
        .l1_break:
    
    ; dividir la distancia entre 4 (para que sea distancia entre elementos, y no bytes)
    mov edx, 0
    mov ebx, 4
    div ebx
    
    mov esp, ebp
    pop ebp
    
    mov [esp+40], eax ; meter el valor de retorno en el espacio que se reservó (4 bytes de push eip + 4 de push array + 32 de pusha)
    ret

