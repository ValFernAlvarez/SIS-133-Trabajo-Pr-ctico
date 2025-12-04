; EJERCICIO 03:
; ---------------------------------------

section .data
    mensaje  db "Ingrese N (entero): ", 0Ah, 0   ; "Ingrese N (entero): \n"
    entrada_usr      db "%d", 0                          ; formato para scanf: "%d"

section .bss
    n_input     resd 1      ; espacio para guardar N (int)

section .text
    global _main
    extern _printf, _scanf, _generar_primos
; ---------------------------------------

_main:
    ; printf("Ingrese N (entero):\n");
    ; -----------------------------------------------------------------
    push mensaje         ; argumento 1: direccion del string
    call _printf
    add  esp, 4             ; limpiar 1 argumento (4 bytes)

    ; scanf("%d", &n_input);
    ; -----------------------------------------------------------------
    push n_input            ; argumento 2: &n_input
    push entrada_usr             ; argumento 1: "%d"
    call _scanf
    add  esp, 8             ; limpiar 2 argumentos

    ; -----------------------------------------------------------------
    ; Cargar N y llamar a la función C:
    ; generar_primos(N);
    ; En cdecl, los argumentos se pasan por pila.
    ; -----------------------------------------------------------------
    mov  eax, [n_input]     ; eax = N
    push eax                ; argumento 1: N
    call _generar_primos
    add  esp, 4             ; limpiar 1 argumento

    ; -----------------------------------------------------------------
    mov  eax, 0
    ret
