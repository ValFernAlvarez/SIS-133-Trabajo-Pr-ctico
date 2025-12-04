; EJERCICIO 01:
; ---------------------------------------

section .data  ; Indica los datos inicializados, es decir, variables que ya tienen un valor al inicio del programa.
    mnesaje_entrada  db "Ingresa N (entero): ", 0Ah, 0   ; EN ORDEN: etiqueta/nombre de memoria - define byte, define una serie de bytes - bytes de ASCII que se utilizaran - valor hexadecimal equivalente a '\n' - terminacion de cadena '\0' ----------------------->  mensaje para pedir N
    entrada_usr      db "%d", 0                    ; etiqueta - define byte - indica imprimir - terminacion  ------------------>  formato para scanf
    salida     db "%d", 0Ah, 0                     ; etiqueta - define byte - indica imprimir - salto de linea - terminacion  ------------------>  formato para imprimir cada numero: "%d\n"

section .bss ; Indica los datos sin inicializar, es decir, variables que no tienen un valor al inicio del programa. El sistema lo rellena con 0.
    n_entrada     resd 1      ; EN ORDE: reserve dword (4 bytes) - '1' reserva un entero de 32 bits  ------------------>  espacio para guardar N (int), se llenara con el scanf 

section .text ; Indica donde esta el codgigo ejecutable. En lo personal, lo considero llamados a funciones epecifcos y necesarios para imprimir y leer datos.
    global _main ; como lo que prgramas fuera el int main()
    extern _printf, _scanf ; similar a bibliotecas en C, se declaran funciones externas que se van a usar
; ---------------------------------------
_main: ; Tambien una etiqueta, indica el comienzo del prograna. Como el int main ()
    ; --- 1. Pedir N al usuario ---
    ; printf("Ingresa N (entero):\n");
    push mnesaje_entrada         ; argumento 1: mensaje
    call _printf            ; llama la funcion que imprime el mensaje
    add esp, 4              ; limpiar 1 argumento (4 bytes) (libera espacio) y ajusta el puntero de la pila. 

    ; scanf("%d", &n_input);
    push n_entrada            ; argumento 2: &n_input
    push entrada_usr             ; argumento 1: "%d"
    call _scanf
    add esp, 8              ; limpiar 2 argumentos

    ; --- 2. Inicialización de la secuencia ---
    ; N = n_input
    mov edi, [n_entrada]      ; EDI (Extended Destination Index)=N (límite superior del bucle)

    ; Si N <= 0, terminar
    cmp edi, 0             ; comparar N con 0, es decir CMP (Comparar) EDI con 0
    jle .fin_programa        ; si N <= 0, saltar al final del programa JLE (Jump if Less or Equal)

    ; i = 1, pot = 3, base = 3
    mov ecx, 1              ; ECX = i (contador): empezamos en 1 (3^1)
    mov eax, 3              ; EAX = pot = 3 (primer término) 
    mov ebx, 3              ; EBX = base = 3
; ---------------------------------------
.loop_inicio:  ; Etiqueta, inicio del bucle
    ; while (i <= N)
    cmp ecx, edi    ; comparar i (ECX) con N (EDI)
    jg .fin_programa    ; si i > N, saltar al final del programa JG (Jump if Greater)

    ; --- 3. Imprimir la potencia actual (EAX) ---
    ; printf("%d\n", pot);
    push ecx                ; guardar i, porque printf puede modificar ECX
    mov esi, eax            ; guardar la potencia actual en ESI

    push esi                ; argumento 2: valor (potencia) baclup de potencia 
    push salida            ; argumento 1: "%d\n"
    call _printf
    add esp, 8              ; limpiar 2 argumentos

    pop ecx                 ; restaurar i
    mov eax, esi            ; restaurar potencia en EAX

    ; --- 4. Calcular siguiente término: pot *= 3 ---
    mul ebx                 ; EAX = EAX * EBX (3); ignoramos EDX

    ; i++
    inc ecx                ; incrementar i

    ; repetir
    jmp .loop_inicio ; salto incondicional al inicio del bucle;

.fin_programa:      ;  ; terminar programa
    mov eax, 0              ; valor de retorno = 0
    ret                     ; retornar al sistema operativo
