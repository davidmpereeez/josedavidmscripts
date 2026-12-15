#!/bin/bash

# Añade un mensaje ($1) al final de actividad.log con la fecha y hora
log_msg() {
    # >> añade la línea al fichero sin borrar lo anterior
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> actividad.log
}

log_msg "Inicio del script"

read -p "Introduce tu nombre: " nombre
log_msg "El usuario ha escrito el nombre: $nombre"

echo "Hola, $nombre"

log_msg "Fin del script"

# Mostramos el log para ver el resultado
echo "--- Contenido de actividad.log ---"
cat actividad.log
