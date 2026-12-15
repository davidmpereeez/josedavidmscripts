#!/bin/bash
# Uso: ./ej091.sh carpeta_a_copiar

# $# es el número de parámetros recibidos: necesitamos exactamente 1
if [ $# -ne 1 ]; then
    echo "Uso: $0 carpeta"
    exit 1
fi

# Comprobamos que el parámetro sea una carpeta que existe
if [ ! -d "$1" ]; then
    echo "Error: '$1' no es una carpeta válida."
    exit 1
fi

# Obtenemos la ruta completa de la carpeta (así funciona también con "." o "../")
carpeta=$(cd "$1" && pwd)
nombre=$(basename "$carpeta")
fecha=$(date +%Y-%m-%d)

# Carpeta donde guardaremos los backups (~ es la carpeta personal del usuario)
destino="$HOME/backups"

# mkdir -p crea la carpeta solo si no existe (y no da error si ya existe)
mkdir -p "$destino"

fichero="$destino/${nombre}_${fecha}.tar.gz"

# tar -czf crea (c) un fichero comprimido (z) con el nombre indicado (f)
# -C entra en la carpeta padre para que el backup no guarde rutas largas
tar -czf "$fichero" -C "$(dirname "$carpeta")" "$nombre"

# $? guarda el resultado del último comando: 0 significa éxito
if [ $? -eq 0 ]; then
    echo "Backup creado: $fichero"
else
    echo "Error al crear el backup."
    exit 1
fi

# Borramos los backups con más de 7 días
# -mtime +7 = modificados hace más de 7 días; -print los muestra; -delete los borra
echo "Eliminando backups con más de 7 días..."
find "$destino" -type f -name "*.tar.gz" -mtime +7 -print -delete
