#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <pthread.h>
#include <time.h>
#include <sys/wait.h>
#include <string.h>

#define ARRAY_SIZE 1000
#define FILENAME "fechas.txt"

int *array_grande;
int numero_a_buscar;
int encontrado = 0;
pthread_mutex_t mutex_archivo;
pthread_mutex_t mutex_encontrado;

void *mostrar_fecha_hora(void *arg) {
    printf("[Proceso 1 - Hilo 1] Iniciado\n");
    
    for(int i=0; i<3; i++) {
        time_t ahora = time(NULL);
        struct tm *tiempo_local = localtime(&ahora);
        char buffer[100];
        strftime(buffer, sizeof(buffer), "%Y-%m-%d %H:%M:%S", tiempo_local);
        printf("[%s] Hora actual\n", buffer);
        usleep(500000);
    }
    
    return NULL;
}

void *guardar_en_archivo(void *arg) {
    printf("[Proceso 1 - Hilo 2] Iniciado\n");
    
    FILE *archivo = fopen(FILENAME, "a");
    if (archivo == NULL) return NULL;
    
    for(int i=0; i<3; i++) {
        time_t ahora = time(NULL);
        struct tm *tiempo_local = localtime(&ahora);
        char buffer[100];
        strftime(buffer, sizeof(buffer), "%Y-%m-%d %H:%M:%S", tiempo_local);
        
        pthread_mutex_lock(&mutex_archivo);
        fprintf(archivo, "%s\n", buffer);
        fflush(archivo);
        pthread_mutex_unlock(&mutex_archivo);
        
        usleep(500000);
    }
    
    fclose(archivo);
    return NULL;
}

void *buscar_primera_mitad(void *arg) {
    printf("[Proceso 2 - Hilo 1] Buscando en primera mitad...\n");
    
    int inicio = 0;
    int fin = ARRAY_SIZE / 2;
    
    for (int i = inicio; i < fin; i++) {
        if (array_grande[i] == numero_a_buscar) {
            printf("[Proceso 2 - Hilo 1] ¡ENCONTRADO! Posición: %d\n", i);
            return NULL;
        }
    }
    
    printf("[Proceso 2 - Hilo 1] No encontrado\n");
    return NULL;
}

void *buscar_segunda_mitad(void *arg) {
    printf("[Proceso 2 - Hilo 2] Buscando en segunda mitad...\n");
    
    int inicio = ARRAY_SIZE / 2;
    int fin = ARRAY_SIZE;
    
    for (int i = inicio; i < fin; i++) {
        if (array_grande[i] == numero_a_buscar) {
            printf("[Proceso 2 - Hilo 2] ¡ENCONTRADO! Posición: %d\n", i);
            return NULL;
        }
    }
    
    printf("[Proceso 2 - Hilo 2] No encontrado\n");
    return NULL;
}

int main() {
    printf("=== PROGRAMA PROCESOS E HILOS ===\n");
    
    pthread_mutex_init(&mutex_archivo, NULL);
    pthread_mutex_init(&mutex_encontrado, NULL);
    
    printf("Número a buscar (0-100): ");
    scanf("%d", &numero_a_buscar);
    
    printf("Creando array de %d elementos...\n", ARRAY_SIZE);
    array_grande = (int*)malloc(ARRAY_SIZE * sizeof(int));
    
    if (array_grande == NULL) return 1;
    
    srand(time(NULL));
    for (int i = 0; i < ARRAY_SIZE; i++) {
        array_grande[i] = rand() % 101;
    }
    
    printf("Buscando número %d...\n", numero_a_buscar);
    
    pid_t pid1 = fork();
    
    if (pid1 == 0) {
        printf("[PROCESO 1] PID: %d\n", getpid());
        
        pthread_t hilo1, hilo2;
        pthread_create(&hilo1, NULL, mostrar_fecha_hora, NULL);
        pthread_create(&hilo2, NULL, guardar_en_archivo, NULL);
        
        pthread_join(hilo1, NULL);
        pthread_join(hilo2, NULL);
        
        exit(0);
    }
    
    pid_t pid2 = fork();
    
    if (pid2 == 0) {
        printf("[PROCESO 2] PID: %d\n", getpid());
        
        pthread_t hilo3, hilo4;
        pthread_create(&hilo3, NULL, buscar_primera_mitad, NULL);
        pthread_create(&hilo4, NULL, buscar_segunda_mitad, NULL);
        
        pthread_join(hilo3, NULL);
        pthread_join(hilo4, NULL);
        
        free(array_grande);
        printf("[PROCESO 2] Búsqueda completada\n");
        exit(0);
    }
    
    printf("[PROCESO PADRE] PID: %d\n", getpid());
    printf("================================\n");
    
    wait(NULL);
    wait(NULL);
    
    pthread_mutex_destroy(&mutex_archivo);
    pthread_mutex_destroy(&mutex_encontrado);
    
    free(array_grande);
    
    printf("\n=== FIN DEL PROGRAMA ===\n");
    printf("Archivo creado: '%s'\n", FILENAME);
    
    return 0;
}
