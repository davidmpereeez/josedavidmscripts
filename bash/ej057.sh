#!/bin/bash

# Pedimos el nombre del archivo
read -p "Escribe el nombre del fichero (ej. foto.jpg): " fichero

# Analizamos la terminación del nombre usando el comodín *
case "$fichero" in
    *.txt)
        echo "Es un fichero de texto."
        ;;
    *.sh)
        echo "Es un script de Bash."
        ;;
    *.jpg|*.png)
        # La barra | significa "o", sirve para agrupar varias opciones
        echo "Es una imagen."
        ;;
    *)
        # El asterisco solo recoge cualquier otro caso
        echo "Tipo desconocido."
        ;;
esac
