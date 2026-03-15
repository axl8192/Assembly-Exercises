%include "io.inc"
section .text
global CMAIN

CMAIN:
    mov ebp, esp; for correct debugging
    push ebp
    mov ebp, esp
    
    ; bit menor a cambiar [esp+4]
    GET_DEC 4, eax
    push eax
    
    ; bit mayor a cambiar [esp]
    GET_DEC 4, eax
    push eax
    
    ; numero a cambiar (eax)
    GET_HEX 4, eax
    
    ; copia del bit menor (mascara) (ebx)
    mov ebx, 1
    mov edx, [esp+4]
    
    .sh1:
        cmp edx, 0
        je .end_sh1
        shl ebx, 1
        dec edx
        jmp .sh1
    .end_sh1:
    
    and ebx, eax
    
    ; copia del bit mayor (mascara) (ecx)
    mov ecx, 1
    mov edx, [esp]
    
    cmp edx, 0
    
    .sh2:
        je .end_sh2
        shl ecx, 1
        dec edx
        jmp .sh2
    .end_sh2:
    
    and ecx, eax
    
    ; mover el bit menor a la posicion del mayor
    mov edx, [esp]
    sub edx, [esp+4]
    
    .sh3:
        je .end_sh3
        shl ebx, 1
        dec edx
        jmp .sh3
    .end_sh3:
    
    ; mover el bit mayor a la posicion del menor
    mov edx, [esp]
    sub edx, [esp+4]
    
    .sh4:
        je .end_sh4
        shr ecx, 1
        dec edx
        jmp .sh4
    .end_sh4:
    
    ; if not zero ():
   ; NOTA: esta super incompleto el programa, pero me da una flojera horrible... 
    
    
    
    mov esp, ebp
    pop ebp
    ret