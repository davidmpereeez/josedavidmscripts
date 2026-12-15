#!/bin/bash

# Comprueba si $1 es un número entero usando una expresión regular
# ^ = inicio, -? = signo menos opcional, [0-9]+ = una o más cifras, $ = final
validar_numero() {
    if [[ "$1" =~ ^-?[0-9]+$ ]]; then
        return 0   # es un entero
    else
        return 1   # no lo es
    fi
}

read -p "Primer número: " num1
if ! validar_numero "$num1"; then
    echo "Error: '$num1' no es un número entero."
    exit 1
fi

read -p "Segundo número: " num2
if ! validar_numero "$num2"; then
    echo "Error: '$num2' no es un número entero."
    exit 1
fi

# Si llegamos aquí, los dos datos son correctos y podemos operar
echo "La suma es: $((num1 + num2))"
echo "El producto es: $((num1 * num2))"
