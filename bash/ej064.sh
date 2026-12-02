#!/bin/bash

# El asterisco (*) representa todos los elementos de la carpeta actual
for elemento in *; do
    # -f comprueba que sea un fichero normal (y no una carpeta)
    if [ -f "$elemento" ]; then
        # 'stat -c%s' obtiene el tamaño exacto en bytes del fichero
        tamano=$(stat -c%s "$elemento")
        echo "$elemento ocupa $tamano bytes"
    fi
done
