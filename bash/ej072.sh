#!/bin/bash

# Creamos los ficheros del 1 al 10
for i in {1..10}; do
    # printf "%02d" pone el número con dos cifras (1 -> 01, 10 -> 10)
    num=$(printf "%02d" "$i")
    # touch crea un fichero vacío
    touch "fich$num.txt"
done

# ls lista los ficheros y wc -l cuenta las líneas, es decir, cuántos hay
total=$(ls fich*.txt | wc -l)
echo "Se han creado $total ficheros."
