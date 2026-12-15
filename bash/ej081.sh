#!/bin/bash

# Definimos la función 'saludar'. $1 es el primer parámetro que recibe
saludar() {
    echo "¡Hola, $1!"
}

# Llamamos a la función tres veces con nombres distintos
saludar "Ana"
saludar "Luis"
saludar "Marta"
