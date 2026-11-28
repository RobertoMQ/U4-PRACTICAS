TITLE Practica 1 - Posicionamiento del cursor y colores en consola

INCLUDE Irvine32.inc

.data
msgTitulo   BYTE "=== Unidad 4: Control de Consola ===", 0
msgInfo1    BYTE "Cursor en fila 4, columna 10 (Cian sobre Negro)", 0
msgInfo2    BYTE "Cursor en fila 7, columna 10 (Amarillo sobre Azul)", 0
msgInfo3    BYTE "Cursor en fila 10, columna 10 (Verde claro sobre Negro)", 0

.code
main PROC
    call Clrscr

    ; Encabezado en blanco brillante sobre negro
    mov eax, white + (black * 16)
    call SetTextColor
    mov dh, 1
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET msgTitulo
    call WriteString

    ; Mensaje 1: cian sobre negro
    mov eax, lightCyan + (black * 16)
    call SetTextColor
    mov dh, 4
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET msgInfo1
    call WriteString

    ; Mensaje 2: amarillo sobre azul
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov dh, 7
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET msgInfo2
    call WriteString

    ; Mensaje 3: verde claro sobre negro
    mov eax, lightGreen + (black * 16)
    call SetTextColor
    mov dh, 10
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET msgInfo3
    call WriteString

    ; Restaurar color normal y mover cursor abajo
    mov eax, lightGray + (black * 16)
    call SetTextColor
    mov dh, 13
    mov dl, 0
    call Gotoxy

    exit
main ENDP
END main