#!/bin/bash

# Recorremos todos los ficheros .txt del directorio actual
for fichero in *.txt; do
    # Comprobamos que exista (si no hay ningún .txt, el bucle recibiría el texto "*.txt")
    if [ -f "$fichero" ]; then
        # mv con otro nombre cambia el nombre del fichero: le añadimos el prefijo bak_
        mv "$fichero" "bak_$fichero"
        echo "$fichero -> bak_$fichero"
    fi
done
