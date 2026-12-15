#!/bin/bash

# Esta función muestra el mayor de los dos números recibidos
maximo() {
    if [ "$1" -gt "$2" ]; then
        echo "El máximo es $1"
    else
        echo "El máximo es $2"
    fi
}

# Esta función no escribe nada: usa 'return' para indicar el resultado
# return 0 significa "sí es par" (éxito), return 1 significa "no es par"
es_par() {
    if [ $(($1 % 2)) -eq 0 ]; then
        return 0
    else
        return 1
    fi
}

read -p "Primer número: " a
read -p "Segundo número: " b

maximo "$a" "$b"

# Llamamos a la función y miramos su código de salida con $?
es_par "$a"
if [ $? -eq 0 ]; then
    echo "$a es par."
else
    echo "$a es impar."
fi
