#!/bin/bash

# Definimos una lista de nombres separados por espacios
nombres="Ana Luis Carlos Marta"

# El bucle toma un nombre en cada vuelta y lo guarda en la variable 'persona'
for persona in $nombres; do
    echo "¡Hola, $persona!"
done
