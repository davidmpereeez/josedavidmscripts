#!/bin/bash

read -p "Nombre del fichero a leer: " fichero

# Comprobamos primero que el fichero exista para evitar errores
if [ -f "$fichero" ]; then
    contador=1
    # 'read -r linea' lee el texto línea a línea hasta llegar al final (< "$fichero")
    while read -r linea; do
        echo "$contador: $linea"
        ((contador++)) # Sumamos 1 al número de línea
    done < "$fichero"
else
    echo "El fichero no existe."
fi
