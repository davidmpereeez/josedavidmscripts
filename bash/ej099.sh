#!/bin/bash
# Uso: ./ej099.sh [fichero_log]      (por defecto /var/log/auth.log)

log="${1:-/var/log/auth.log}"

# -r comprueba que el fichero exista y se pueda leer
if [ ! -r "$log" ]; then
    echo "Error: no se puede leer el fichero $log"
    exit 1
fi

# Los intentos fallidos aparecen en líneas como:
#   Failed password for pepe from 10.0.0.5 port 22 ssh2
#   Failed password for invalid user admin from 10.0.0.5 port 22 ssh2
echo "=== Top 5 usuarios con intentos fallidos ==="
# grep se queda con las líneas de fallos
# sed extrae solo el nombre de usuario (quita "invalid user " si aparece)
# sort agrupa, 'uniq -c' cuenta repetidos, 'sort -rn' ordena de más a menos, head -n 5 muestra 5
grep "Failed password" "$log" \
    | sed -E 's/.*Failed password for (invalid user )?([^ ]+) from .*/\2/' \
    | sort | uniq -c | sort -rn | head -n 5

echo ""
echo "=== Top 5 IPs con intentos fallidos ==="
# Aquí sed extrae la dirección IP que va después de la palabra "from"
grep "Failed password" "$log" \
    | sed -E 's/.*from ([0-9a-fA-F.:]+) port.*/\1/' \
    | sort | uniq -c | sort -rn | head -n 5
