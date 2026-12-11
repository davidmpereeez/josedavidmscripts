#!/bin/bash

read -p "Introduce un número: " n

# El factorial de 5 es 5 x 4 x 3 x 2 x 1, así que multiplicamos desde 1 hasta N
factorial=1
contador=1

# Mientras el contador sea menor o igual (-le) que N, seguimos multiplicando
while [ "$contador" -le "$n" ]; do
    factorial=$((factorial * contador))
    ((contador++))
done

echo "El factorial de $n es: $factorial"
