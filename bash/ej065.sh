#!/bin/bash

# {10..0} cuenta hacia atrás desde 10 hasta 0
for i in {10..0}; do
    echo "$i"
    # Pausamos el script durante 1 segundo antes de la siguiente vuelta
    sleep 1
done

echo "¡Despegue!"
