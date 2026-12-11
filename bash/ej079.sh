#!/bin/bash

# Repetimos 3 veces para tener 3 muestras
for i in {1..3}; do
    # date +%H:%M:%S da la hora actual (horas:minutos:segundos)
    hora=$(date +%H:%M:%S)
    # uptime muestra la carga del sistema (load average)
    carga=$(uptime)

    # >> añade la línea al final del fichero sin borrar lo anterior
    echo "$hora - $carga" >> monitor.log

    # Esperamos 5 segundos, menos después de la última muestra
    if [ "$i" -lt 3 ]; then
        sleep 5
    fi
done

# Mostramos el contenido del log
cat monitor.log
