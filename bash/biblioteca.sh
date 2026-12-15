#!/bin/bash
# Biblioteca de funciones: este fichero solo define funciones, no hace nada por sí solo

# Dibuja una línea de guiones
linea() {
    echo "--------------------"
}

# Muestra un título entre dos líneas. $1 es el texto del título
cabecera() {
    linea
    echo "  $1"
    linea
}
