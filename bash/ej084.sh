#!/bin/bash

# La función recibe una ruta ($1) y dice si existe y de qué tipo es
comprobar_fichero() {
    # -e comprueba que exista, -f que sea fichero normal, -d que sea directorio
    if [ -e "$1" ]; then
        if [ -f "$1" ]; then
            echo "$1 existe y es un fichero."
        elif [ -d "$1" ]; then
            echo "$1 existe y es un directorio."
        else
            echo "$1 existe pero es de otro tipo."
        fi
    else
        echo "$1 NO existe."
    fi
}

# Reutilizamos la misma función con tres rutas distintas
comprobar_fichero "/etc/passwd"
comprobar_fichero "/tmp"
comprobar_fichero "/no_existe.txt"
