#!/bin/bash
# Uso: ./ej097.sh carpeta tamaño_máximo_en_KB

if [ $# -ne 2 ] || [ ! -d "$1" ]; then
    echo "Uso: $0 carpeta tamaño_máximo_KB"
    exit 1
fi

carpeta="$1"
max_kb="$2"

# Comprobamos que el tamaño máximo sea un número
if ! [[ "$max_kb" =~ ^[0-9]+$ ]]; then
    echo "Error: el tamaño máximo debe ser un número (en KB)."
    exit 1
fi

fecha=$(date +%Y-%m-%d_%H-%M-%S)

# Creamos la subcarpeta 'antiguos' si no existe
mkdir -p "$carpeta/antiguos"

# Recorremos todos los ficheros .log de la carpeta
for fichero in "$carpeta"/*.log; do

    # Si no hay ningún .log, el bucle recibe el texto "*.log": lo saltamos
    if [ ! -f "$fichero" ]; then
        continue
    fi

    # stat -c%s da el tamaño en bytes; dividimos entre 1024 para tenerlo en KB
    tamano_kb=$(( $(stat -c%s "$fichero") / 1024 ))

    if [ "$tamano_kb" -gt "$max_kb" ]; then
        nombre=$(basename "$fichero")

        # gzip -c escribe el resultado comprimido por pantalla y '>' lo guarda en el fichero indicado
        # (así no se toca el original hasta saber que la compresión ha ido bien)
        if gzip -c "$fichero" > "$carpeta/antiguos/${nombre}_${fecha}.gz"; then
            # '>' sin comando deja el fichero original vacío
            > "$fichero"
            echo "$nombre ($tamano_kb KB) -> comprimido y vaciado."
        else
            echo "Error al comprimir $nombre, no se ha vaciado."
        fi
    fi
done
