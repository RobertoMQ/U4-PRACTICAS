#include <stdio.h>

extern int sumar_valores(int a, int b);
extern unsigned int contar_bits_activos(unsigned int mascara);

int main(void)
{
    int x = 15, y = 27;
    unsigned int mascara = 0x0000001D; /* bits 0, 2, 3 y 4 encendidos */

    int suma = sumar_valores(x, y);
    unsigned int bits = contar_bits_activos(mascara);

    printf("Practica 2 - Programacion hibrida C + MASM\n");
    printf("Suma (%d + %d) calculada en ASM: %d\n", x, y, suma);
    printf("Bits activos en 0x%08X calculados en ASM: %u\n", mascara, bits);

    return 0;
}