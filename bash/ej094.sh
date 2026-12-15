#!/bin/bash
# Genera un informe del sistema en el fichero informe_HOSTNAME_FECHA.txt

host=$(hostname)
fecha=$(date +%Y-%m-%d)
informe="informe_${host}_${fecha}.txt"

# Cargamos /etc/os-release, que define la variable PRETTY_NAME (nombre del sistema)
source /etc/os-release

# Las llaves { } agrupan todos los comandos y '>' guarda toda su salida en el informe
{
    echo "===== INFORME DEL SISTEMA ====="
    echo "Equipo: $host"
    echo "Fecha:  $(date '+%Y-%m-%d %H:%M:%S')"
    echo ""
    echo "--- Sistema operativo ---"
    echo "$PRETTY_NAME"
    echo ""
    echo "--- Kernel ---"
    uname -r
    echo ""
    echo "--- Dirección IP ---"
    hostname -I
    echo ""
    echo "--- Tiempo encendido (uptime) ---"
    uptime -p
    echo ""
    echo "--- Uso de disco ---"
    df -h
    echo ""
    echo "--- Memoria ---"
    free -h
    echo ""
    echo "--- 5 procesos que más CPU consumen ---"
    # --sort=-%cpu ordena de mayor a menor CPU; head -n 6 = cabecera + 5 procesos
    ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6
} > "$informe"

echo "Informe creado: $informe"
