#!/bin/bash

# Pedimos el número base
read -p "Introduce un número: " num

# Recorremos del 1 al 10 y vamos multiplicando en cada vuelta
for i in {1..10}; do
    resultado=$((num * i))
    echo "$num x $i = $resultado"
done
