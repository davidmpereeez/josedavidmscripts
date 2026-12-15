#!/bin/bash

# La función recibe dos números ($1 y $2) y muestra el resultado con echo
suma() {
    echo $(($1 + $2))
}

read -p "Primer número: " num1
read -p "Segundo número: " num2

# $( ) captura lo que muestra la función y lo guarda en la variable
resultado=$(suma "$num1" "$num2")

echo "La suma de $num1 y $num2 es: $resultado"
