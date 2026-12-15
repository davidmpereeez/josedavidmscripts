#!/bin/bash
# Uso: sudo ./ej095.sh nombre_del_servicio

log="/var/log/vigilante.log"

if [ "$EUID" -ne 0 ]; then
    echo "Error: este script debe ejecutarse como root."
    exit 1
fi

if [ $# -ne 1 ]; then
    echo "Uso: $0 servicio"
    exit 1
fi

servicio="$1"

# Función que muestra un mensaje por pantalla y lo guarda en el log con fecha y hora
registrar() {
    echo "$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$log"
}

registrar "Comprobando el servicio $servicio..."

# 'systemctl is-active --quiet' no escribe nada: solo devuelve 0 si el servicio está activo
if systemctl is-active --quiet "$servicio"; then
    registrar "El servicio $servicio está ACTIVO."
else
    registrar "El servicio $servicio está CAÍDO. Intentando reiniciarlo..."
    systemctl restart "$servicio"

    # Esperamos un poco y volvemos a comprobar
    sleep 2
    if systemctl is-active --quiet "$servicio"; then
        registrar "El servicio $servicio se ha reiniciado correctamente."
    else
        registrar "ERROR: no se ha podido reiniciar el servicio $servicio."
        exit 1
    fi
fi
