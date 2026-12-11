#!/bin/bash

# El bucle de fuera elige la tabla (del 1 al 10)
for tabla in {1..10}; do
    echo "Tabla del $tabla"
    # El bucle de dentro multiplica la tabla por cada número del 1 al 10
    for i in {1..10}; do
        echo "$tabla x $i = $((tabla * i))"
    done
    # Línea para separar una tabla de la siguiente
    echo "--------------------"
done
