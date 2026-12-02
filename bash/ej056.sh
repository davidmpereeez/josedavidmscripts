#!/bin/bash

# Pedimos el año al usuario y lo guardamos en la variable 'anio'
read -p "Introduce un año: " anio

# Comprobamos la regla: (divisible por 4 Y no por 100) O (divisible por 400)
# El símbolo % calcula el resto de una división; si es 0, es divisible
if (( (anio % 4 == 0 && anio % 100 != 0) || (anio % 400 == 0) )); then
    echo "El año $anio es bisiesto."
else
    echo "El año $anio NO es bisiesto."
fi
