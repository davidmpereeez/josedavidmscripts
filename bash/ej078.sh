#!/bin/bash

# IFS=: separa cada línea por los dos puntos (:)
# Los campos de /etc/passwd son: usuario:clave:uid:gid:comentario:carpeta:shell
while IFS=: read -r usuario clave uid gid comentario carpeta shell; do
    # %-20s reserva 20 caracteres para el usuario y así queda en columnas
    printf "El usuario %-20s usa la shell %s\n" "$usuario" "$shell"
done < /etc/passwd
