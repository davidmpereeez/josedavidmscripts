#!/bin/bash
# Uso: ./ej096.sh ruta

if [ $# -ne 1 ] || [ ! -d "$1" ]; then
    echo "Uso: $0 ruta_de_una_carpeta"
    exit 1
fi

ruta="$1"

# Función que busca los ficheros *.tmp y *~ (los '$@' son opciones extra para find)
# \( ... \) agrupa las dos condiciones y -o significa "o"
buscar() {
    find "$ruta" -type f \( -name "*.tmp" -o -name "*~" \) "$@"
}

# wc -l cuenta las líneas, es decir, cuántos ficheros se han encontrado
total=$(buscar | wc -l)

if [ "$total" -eq 0 ]; then
    echo "No hay ficheros temporales en $ruta."
    exit 0
fi

# -print0 separa los nombres con un carácter nulo (así funcionan nombres con espacios)
# du -ch suma el tamaño de todos; tail -n 1 se queda con la última línea (el total)
espacio=$(buscar -print0 | du -ch --files0-from=- | tail -n 1 | cut -f1)

echo "Ficheros temporales encontrados: $total"
echo "Espacio que ocupan: $espacio"

# Pedimos confirmación al usuario
read -p "¿Quieres borrarlos? (s/n): " respuesta

if [ "$respuesta" = "s" ]; then
    buscar -delete
    echo "Ficheros borrados."
else
    echo "No se ha borrado nada."
fi
