TITLE Practica 3 - Consulta y deteccion de unidades de almacenamiento

INCLUDE Irvine32.inc
GetLogicalDrives PROTO

.data
msgInicio       BYTE "Monitoreando unidades logicas (presiona o conecta/desconecta USB)...", 0Dh, 0Ah, 0
msgNuevaUnidad  BYTE "Nueva unidad detectada: ", 0
msgRetirada     BYTE "Unidad retirada: ", 0
dosPuntosBarra  BYTE ":\\", 0Dh, 0Ah, 0

unidadesPrevias DWORD 0
unidadesActuales DWORD 0
mascaraCambio   DWORD 0

.code
main PROC
    call Clrscr
    mov edx, OFFSET msgInicio
    call WriteString

    ; Leer mascara inicial de unidades
    INVOKE GetLogicalDrives
    mov unidadesPrevias, eax

bucle_monitoreo:
    mov eax, 300
    call Delay

    INVOKE GetLogicalDrives
    mov unidadesActuales, eax

    ; Detectar unidades nuevas: actuales AND (NOT previas)
    mov eax, unidadesPrevias
    not eax
    and eax, unidadesActuales
    mov mascaraCambio, eax
    test eax, eax
    jz revisar_retiradas

    mov ecx, 0
buscar_nueva:
    cmp ecx, 26
    jae revisar_retiradas
    bt mascaraCambio, ecx
    jnc sig_nueva

    mov eax, lightGreen + (black * 16)
    call SetTextColor
    mov edx, OFFSET msgNuevaUnidad
    call WriteString

    mov eax, ecx
    add al, 'A'
    call WriteChar
    mov edx, OFFSET dosPuntosBarra
    call WriteString

    mov eax, lightGray + (black * 16)
    call SetTextColor

sig_nueva:
    inc ecx
    jmp buscar_nueva

revisar_retiradas:
    ; Detectar unidades retiradas: previas AND (NOT actuales)
    mov eax, unidadesActuales
    not eax
    and eax, unidadesPrevias
    mov mascaraCambio, eax
    test eax, eax
    jz actualizar_estado

    mov ecx, 0
buscar_retirada:
    cmp ecx, 26
    jae actualizar_estado
    bt mascaraCambio, ecx
    jnc sig_retirada

    mov eax, lightRed + (black * 16)
    call SetTextColor
    mov edx, OFFSET msgRetirada
    call WriteString

    mov eax, ecx
    add al, 'A'
    call WriteChar
    mov edx, OFFSET dosPuntosBarra
    call WriteString

    mov eax, lightGray + (black * 16)
    call SetTextColor

sig_retirada:
    inc ecx
    jmp buscar_retirada

actualizar_estado:
    mov eax, unidadesActuales
    mov unidadesPrevias, eax
    jmp bucle_monitoreo

    exit
main ENDP
END main