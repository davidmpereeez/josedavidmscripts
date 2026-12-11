#!/bin/bash

read -p "Altura de la pirámide: " n

# El bucle de fuera recorre las filas, de la 1 a la N
for ((fila=1; fila<=n; fila++)); do
    # Primero escribimos los espacios de la izquierda (N - fila)
    for ((espacio=1; espacio<=n-fila; espacio++)); do
        echo -n " "   # -n evita el salto de línea
    done
    # Después escribimos los asteriscos (1, 3, 5, 7...)
    for ((asterisco=1; asterisco<=2*fila-1; asterisco++)); do
        echo -n "*"
    done
    # Salto de línea para pasar a la siguiente fila
    echo ""
done
