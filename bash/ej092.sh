#!/bin/bash
# Uso: sudo ./ej092.sh fichero_usuarios.txt
# El fichero debe tener una línea por usuario con el formato  usuario:grupo

# $EUID vale 0 cuando el script lo ejecuta root
if [ "$EUID" -ne 0 ]; then
    echo "Error: este script debe ejecutarse como root."
    exit 1
fi

if [ $# -ne 1 ] || [ ! -f "$1" ]; then
    echo "Uso: $0 fichero_usuarios"
    exit 1
fi

# Contadores para el resumen final
creados=0
omitidos=0
grupos_creados=0
errores=0

# IFS=: separa cada línea por los dos puntos
# '|| [ -n "$usuario" ]' permite leer también la última línea si no acaba en salto de línea
while IFS=: read -r usuario grupo || [ -n "$usuario" ]; do

    # Saltamos las líneas en blanco
    if [ -z "$usuario" ]; then
        continue
    fi

    # Si falta el grupo, la línea es incorrecta
    if [ -z "$grupo" ]; then
        echo "Línea incorrecta (falta el grupo): $usuario"
        ((errores++))
        continue
    fi

    # 'id' falla si el usuario no existe; si existe, lo omitimos
    if id "$usuario" > /dev/null 2>&1; then
        echo "El usuario $usuario ya existe, se omite."
        ((omitidos++))
        continue
    fi

    # 'getent group' falla si el grupo no existe; en ese caso lo creamos
    if ! getent group "$grupo" > /dev/null; then
        groupadd "$grupo"
        echo "Grupo $grupo creado."
        ((grupos_creados++))
    fi

    # useradd crea el usuario: -m crea su carpeta personal, -g le asigna el grupo
    if useradd -m -g "$grupo" "$usuario"; then
        echo "Usuario $usuario creado en el grupo $grupo."
        ((creados++))
    else
        echo "Error al crear el usuario $usuario."
        ((errores++))
    fi
done < "$1"

# Resumen final
echo ""
echo "===== RESUMEN ====="
echo "Usuarios creados:  $creados"
echo "Usuarios omitidos: $omitidos"
echo "Grupos creados:    $grupos_creados"
echo "Errores:           $errores"
