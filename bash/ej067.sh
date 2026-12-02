#!/bin/bash

read -p "Introduce un número N: " n

suma=0
contador=1

# Mientras el contador sea menor o igual (-le) que N, seguimos sumando
while [ "$contador" -le "$n" ]; do
    suma=$((suma + contador))
    ((contador++))
done

echo "La suma total de 1 a $n es: $suma"
