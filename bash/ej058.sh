#!/bin/bash

# Pedimos la edad
read -p "Introduce tu edad: " edad

# -ge significa "mayor o igual que" (>=)
# -le significa "menor o igual que" (<=)
# && obliga a que se cumplan ambas condiciones a la vez
if [ "$edad" -ge 16 ] && [ "$edad" -le 67 ]; then
    echo "Estás en edad laboral."
else
    echo "NO estás en edad laboral."
fi
