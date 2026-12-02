#!/bin/bash
# Nota: Este script se ejecuta pasando nombres al llamarlo: ./script70.sh a.txt b.txt

# "$@" contiene todos los parámetros que se escribieron al ejecutar el script
for param in "$@"; do
    # -f comprueba si existe como fichero
    if [ -f "$param" ]; then
        echo "$param -> SÍ es un fichero existente."
    else
        echo "$param -> NO existe (o no es un fichero)."
    fi
done
