# Escribir un script .sh para generar la serie Fibonacci 
# para un dato entero N leído desde teclado.
# Le pido al usuario que ingrese N
echo -n "Ingrese N: "
read N

# Variables iniciales de la serie Fibonacci
a=0
b=1

# Recorremos desde 0 hasta N-1
for ((i=0; i<N; i++)); do
    # Imprimo el número actual
    echo -n "$b "

    # Calculo el siguiente valor de la serie
    temp=$((a + b))

    # Actualizo las variables para la siguiente iteración
    a=$b
    b=$temp
done

echo  # salto de línea final