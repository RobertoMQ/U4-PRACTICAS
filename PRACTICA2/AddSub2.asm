; Modulo en ensamblador para programacion hibrida con C (cdecl)
.386
.model flat, c

.code

; int sumar_valores(int a, int b)
sumar_valores PROC, a:DWORD, b:DWORD
    mov eax, a
    add eax, b
    ret
sumar_valores ENDP

; unsigned int contar_bits_activos(unsigned int mascara)
contar_bits_activos PROC, mascara:DWORD
    mov edx, mascara
    xor eax, eax
    xor ecx, ecx
bucle_bits:
    cmp ecx, 32
    jae fin_bits
    bt edx, ecx
    jnc siguiente
    inc eax
siguiente:
    inc ecx
    jmp bucle_bits
fin_bits:
    ret
contar_bits_activos ENDP

END