#!/bin/bash

# Pedimos los dos números y el símbolo de la operación
read -p "Primer número: " num1
read -p "Segundo número: " num2
read -p "Operación (+, -, x, /): " op

# Evaluamos qué operación ha elegido el usuario
case "$op" in
    +)
        echo "Resultado: $((num1 + num2))"
        ;;
    -)
        echo "Resultado: $((num1 - num2))"
        ;;
    x)
        echo "Resultado: $((num1 * num2))"
        ;;
    /)
        # Antes de dividir, comprobamos si el segundo número es cero
        if [ "$num2" -eq 0 ]; then
            echo "Error: No se puede dividir por cero."
        else
            echo "Resultado: $((num1 / num2))"
        fi
        ;;
    *)
        echo "Operación no válida."
        ;;
esac
