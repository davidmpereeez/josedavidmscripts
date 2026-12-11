#!/bin/bash

suma=0

# 'while true' repite para siempre; solo salimos con break
while true; do
    read -p "Introduce un número (0 para terminar): " n

    # Si es 0, salimos del bucle con break
    if [ "$n" -eq 0 ]; then
        break
    fi

    # Si es negativo, continue salta a la siguiente vuelta sin sumarlo
    if [ "$n" -lt 0 ]; then
        echo "Número negativo, se ignora."
        continue
    fi

    # Si llegamos aquí, es positivo y lo sumamos
    suma=$((suma + n))
done

echo "La suma de los números positivos es: $suma"
