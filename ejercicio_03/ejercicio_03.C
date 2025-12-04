// EJERCICIO 03:
// ---------------------------------------

// primos.c
#include <stdio.h>
#include <math.h>
#include <stdbool.h>

// Función auxiliar para saber si un número es primo
static bool es_primo(int x) {
    if (x < 2) return false;
    if (x == 2) return true;
    if (x % 2 == 0) return false;
    // ------------------------------------
    int limite = (int)sqrt((double)x);
    // ------------------------------------
    for (int i = 3; i <= limite; i += 2) {
        if (x % i == 0) {
            return false;
        }
    }
    return true;
}

// Función pedida: generar (imprimir) los primos para un N dado
// Esto es lo que vas a llamar desde NASM
void generar_primos(int N) {
    printf("Primos hasta %d:\n", N);
    // ------------------------------------
    for (int i = 2; i <= N; i++) {
        if (es_primo(i)) {
            printf("%d ", i);
        }
    }
    // ------------------------------------
    printf("\n");
}
