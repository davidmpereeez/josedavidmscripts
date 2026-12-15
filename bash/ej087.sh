#!/bin/bash

# Una función recursiva es una función que se llama a sí misma
# factorial(5) = 5 x factorial(4), y así hasta llegar a 1
factorial() {
    # Caso base: el factorial de 0 o de 1 es 1 (aquí se para la recursión)
    if [ "$1" -le 1 ]; then
        echo 1
    else
        local anterior
        # Llamamos a la función con N-1 y capturamos su resultado
        anterior=$(factorial $(($1 - 1)))
        echo $(($1 * anterior))
    fi
}

read -p "Introduce un número: " n
echo "El factorial de $n es: $(factorial "$n")"
