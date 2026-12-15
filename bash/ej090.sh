#!/bin/bash

# Cada opción del menú tiene su propia función
fecha() {
    date
}

espacio_disco() {
    # df -h muestra el espacio de los discos en formato fácil de leer
    df -h
}

usuarios() {
    who
}

opcion=""

# Mientras la opción NO sea "0", seguimos mostrando el menú
while [ "$opcion" != "0" ]; do
    echo "--- MENÚ ---"
    echo "1) Ver fecha"
    echo "2) Espacio en disco"
    echo "3) Usuarios conectados"
    echo "0) Salir"
    read -p "Elige una opción: " opcion

    # Cada opción llama a una función distinta
    case "$opcion" in
        1) fecha ;;
        2) espacio_disco ;;
        3) usuarios ;;
        0) echo "Saliendo..." ;;
        *) echo "Opción incorrecta." ;;
    esac
    echo "" # Línea en blanco para separar
done
