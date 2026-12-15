#!/bin/bash

# 'source' carga las funciones del otro fichero para poder usarlas aquí
# (el fichero biblioteca.sh debe estar en la misma carpeta que este script)
source "$(dirname "$0")/biblioteca.sh"

cabecera "Programa principal"
echo "Estas funciones vienen de biblioteca.sh"
linea
echo "Fin del programa"
