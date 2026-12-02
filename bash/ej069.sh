#!/bin/bash

opcion=""

# Mientras la opción NO sea (-ne o !=) "0", seguimos mostrando el menú
while [ "$opcion" != "0" ]; do
    echo "--- MENÚ ---"
    echo "1) Ver fecha"
    echo "2) Usuarios conectados"
    echo "3) Directorio actual"
    echo "0) Salir"
    read -p "Elige una opción: " opcion

    case "$opcion" in
        1) date ;;
        2) who ;;
        3) pwd ;;
        0) echo "Saliendo..." ;;
        *) echo "Opción incorrecta." ;;
    esac
    echo "" # Línea en blanco para separar
done
