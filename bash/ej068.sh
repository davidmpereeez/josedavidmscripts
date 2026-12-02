#!/bin/bash

clave=""
intentos=0

# 'until' repite el bloque HASTA QUE se cumpla la condición (que clave sea "secreto")
until [ "$clave" = "secreto" ]; do
    read -p "Introduce la contraseña: " clave
    ((intentos++)) # Sumamos un intento en cada vuelta
done

echo "¡Correcto! Lo has logrado en $intentos intentos."
