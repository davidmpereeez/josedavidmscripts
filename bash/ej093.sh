#!/bin/bash
# Uso: ./ej093.sh [umbral]      (por defecto 80)

# ${1:-80} significa: usa el parámetro 1 y, si no hay, usa 80
umbral="${1:-80}"

# Comprobamos que el umbral sea un número (expresión regular: solo cifras)
if ! [[ "$umbral" =~ ^[0-9]+$ ]]; then
    echo "Error: el umbral debe ser un número."
    exit 1
fi

log="alertas_disco.log"
alertas=0

# df -P muestra las particiones con un formato fijo; tail quita la primera línea (cabecera)
# Leemos cada línea separando sus columnas en variables
while read -r sistema bloques usados disponible porcentaje montaje; do

    # ${porcentaje%\%} quita el símbolo % del final (de "85%" deja "85")
    uso=${porcentaje%\%}

    # Si no es un número (algunas particiones especiales), la saltamos
    if ! [[ "$uso" =~ ^[0-9]+$ ]]; then
        continue
    fi

    # -gt significa "mayor que"
    if [ "$uso" -gt "$umbral" ]; then
        mensaje="ALERTA: $montaje ($sistema) está al $uso% (umbral: $umbral%)"
        echo "$mensaje"
        # Guardamos la alerta en el log con fecha y hora
        echo "$(date '+%Y-%m-%d %H:%M:%S') - $mensaje" >> "$log"
        ((alertas++))
    fi
done < <(df -P -x tmpfs -x devtmpfs -x squashfs | tail -n +2)

if [ "$alertas" -eq 0 ]; then
    echo "Todo correcto: ninguna partición supera el $umbral%."
fi
