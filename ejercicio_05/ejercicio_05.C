#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
/*Escribir un programa que calcule el valor aproximado de PI por el método de Monte Carlo
utilizando 4 hilos y 10000000 de puntos en el plano cartesiano*/

// Cantidad total de puntos que vamos a generar
#define TOTAL_PUNTOS 10000000

// Vamos a usar 4 hilos
#define HILOS 4

// Variable global donde todos los hilos sumarán sus puntos dentro del círculo
unsigned long dentro_total = 0;

// Mutex para evitar que varios hilos modifiquen dentro_total al mismo tiempo
pthread_mutex_t lock;

// Función que ejecuta cada hilo
void* worker(void* arg) {
    // Cada hilo trabaja con la misma cantidad de puntos
    unsigned long puntos = TOTAL_PUNTOS / HILOS;
    unsigned long dentro = 0;

    // Generamos coordenadas aleatorias (x,y) en el rango [0,1]
    for (unsigned long i = 0; i < puntos; i++) {
        double x = (double)rand() / RAND_MAX;
        double y = (double)rand() / RAND_MAX;

        // Si el punto (x,y) está dentro del círculo unidad, lo contamos
        if (x*x + y*y <= 1.0)
            dentro++;
    }

    // Evitamos conflicto al sumar al total
    pthread_mutex_lock(&lock);
    dentro_total += dentro;
    pthread_mutex_unlock(&lock);

    return NULL;
}

int main() {
    pthread_t hilo[HILOS];
    // Iniciamos el mutex
    pthread_mutex_init(&lock, NULL);
    // Creamos los 4 hilos
    for (int i = 0; i < HILOS; i++) {
        pthread_create(&hilo[i], NULL, worker, NULL);
    }
    // Esperamos a que todos terminen
    for (int i = 0; i < HILOS; i++) {
        pthread_join(hilo[i], NULL);
    }
    // Fórmula de Monte Carlo: PI ≈ 4 * (puntos dentro / puntos totales)
    double pi = 4.0 * (double)dentro_total / (double)TOTAL_PUNTOS;
    printf("Valor aproximado de PI = %f\n", pi);
    // Liberamos el mutex
    pthread_mutex_destroy(&lock);

    return 0;
}