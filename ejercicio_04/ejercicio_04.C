#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>                             // para fork y execlp.
#include <sys/types.h>                          // Librerias para fuciones de sistema
#include <sys/wait.h>                           // para wait

int main(int argc, char *argv[]) {
    pid_t pid;

    printf("proceso 1\n");                      // Imprimimos "proceso 1"

    // =========================
    pid = fork();                               // Con fork creamos un nuevo proceso a través de una copia del proceso actual
    if (pid < 0) {
        perror("Error en fork para ls");
        exit(EXIT_FAILURE);
    }
    // =========================
    if (pid == 0) {
        execlp("ls", "ls", "-l", (char *)NULL);
        perror("Error en execlp(ls)");          // excelp() reemplaza el proceso actual, si falla imprime un error)
        exit(EXIT_FAILURE);
    }
    // =========================
    pid = fork();
    if (pid < 0) {
        perror("Error en fork para touch");
        exit(EXIT_FAILURE);
    }
    // =========================
    if (pid == 0) {
        execlp("touch", "touch", "texto.txt", (char *)NULL);
        perror("Error en execlp(touch)");
        exit(EXIT_FAILURE);
    }
    // =========================
    pid = fork();
    if (pid < 0) {
        perror("Error en fork para cat");
        exit(EXIT_FAILURE);
    }
    // =========================
    if (pid == 0) {

        const char *archivo = "ejercicio_04.c";
        execlp("cat", "cat", archivo, (char *)NULL);
        perror("Error en execlp(cat)");
        exit(EXIT_FAILURE);
    }
    // =========================
    for (int i = 0; i < 3; i++) {
        wait(NULL);
    }
    return 0;
}
