; EJERCICIO 02:
; ---------------------------------------

section .data
    titulo  db "N:", 0Ah, 0          ; "Secuencia:\n"
    salida     db "%d, ", 0                     ; formato para imprimir cada numero: "%d, "
    salto_de_linea db 0Ah, 0                        ; "\n"

section .bss
    N   resd 1        ; aqui se almacenara N (int de 32 bits)

section .text
    global _main
    extern _printf

; -----------------------------------------------------------------

_main:
    ; Inicializar N en memoria (CAMBIA ESTE VALOR SEGUN EL EJEMPLO)
    mov dword [N], 14      ; Ejemplo: N = 14  (puedes cambiarlo)
    ; Imprimir encabezado: "Secuencia:\n"
    ; printf("Secuencia:\n");
    push titulo
    call _printf
    add  esp, 4

    ; Cargar N desde .bss
    mov  edi, [N]          ; EDI = N (cantidad total de terminos)
    cmp  edi, 0
    jle  .fin_programa     ; si N <= 0, salir


    xor  ecx, ecx          ; total_count = 0
    mov  eax, 1            ; valor actual = 1

; -----------------------------------------------------------------

.bucle_ext:
    ; Si ya imprimimos N terminos, terminamos
    cmp  ecx, edi
    jge  .fin_programa

    ; reps = valor actual
    mov  ebx, eax          ; EBX = reps = valor actual
    xor  edx, edx          ; EDX = 0 (contador interno)

; -----------------------------------------------------------------

.bucle_int:
    ; Verificar si ya llegamos a N terminos
    cmp  ecx, edi
    jge  .fin_programa     ; si total_count >= N, salir

    ; Verificar si ya imprimimos "valor actual" suficientes veces
    cmp  edx, ebx
    jge  .fin_int       ; si edx >= reps, salir del inner_loop

    ; -----------------------------------------------------------------
    ; Imprimir el valor actual (EAX)
    ; printf("%d, ", valor);
    ; Cuidamos ECX, EDX, EBX porque printf puede modificar registros
    ; -----------------------------------------------------------------
    push ecx               ; guardar total_count
    push edx               ; guardar contador interno
    push ebx               ; guardar reps
    push eax               ; segundo argumento: valor
    push salida           ; primer argumento: "%d, "
    call _printf
    add  esp, 8            ; limpiar 2 argumentos (fmt, valor)
    pop  ebx               ; restaurar reps
    pop  edx               ; restaurar contador interno
    pop  ecx               ; restaurar total_count

    ; Actualizar contadores
    inc  ecx               ; total_count++
    inc  edx               ; contador interno++

    ; Repetir para este mismo valor mientras no se alcancen reps y N
    jmp  .bucle_int

; -----------------------------------------------------------------

.fin_int:
    ; Hemos impreso "valor actual" la cantidad de veces requerida
    ; Pasamos al siguiente valor: 1 -> 2 -> 3 -> ...
    inc  eax               ; valor actual++

    ; Volver al bucle exterior (revisar N y comenzar reps nuevas)
    jmp  .bucle_ext

; -----------------------------------------------------------------

.fin_programa:
    ; Imprimir salto de linea final
    push salto_de_linea
    call _printf
    add  esp, 4

    ; return 0;
    mov  eax, 0
    ret
