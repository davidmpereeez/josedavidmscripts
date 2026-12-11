#!/bin/bash

# $RANDOM da un número aleatorio grande; con % 100 + 1 lo dejamos entre 1 y 100
secreto=$((RANDOM % 100 + 1))
intento=0
intentos=0

# Repetimos HASTA QUE el usuario acierte el número
until [ "$intento" -eq "$secreto" ]; do
    read -p "Adivina el número (1-100): " intento
    ((intentos++)) # Sumamos un intento en cada vuelta

    # -lt significa "menor que", -gt significa "mayor que"
    if [ "$intento" -lt "$secreto" ]; then
        echo "El número buscado es MAYOR."
    elif [ "$intento" -gt "$secreto" ]; then
        echo "El número buscado es MENOR."
    fi
done

echo "¡Correcto! El número era $secreto y lo has logrado en $intentos intentos."
