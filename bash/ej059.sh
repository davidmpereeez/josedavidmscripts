#!/bin/bash

# Enviamos 1 solo paquete (-c 1) a Google (8.8.8.8)
# > /dev/null oculta el texto técnico del ping para que no ensucie la pantalla
ping -c 1 8.8.8.8 > /dev/null 2>&1

# $? guarda el resultado del último comando: 0 significa éxito, otro número es error
if [ $? -eq 0 ]; then
    echo "Hay conexión a Internet."
else
    echo "No hay conexión a Internet."
fi
