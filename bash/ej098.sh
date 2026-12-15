#!/bin/bash
# Uso: sudo ./ej098.sh
# Pensado para Debian/Ubuntu (usa apt-get)

# Rutas que usa el script
conf="/etc/samba/smb.conf"
base="/srv/samba"

if [ "$EUID" -ne 0 ]; then
    echo "Error: este script debe ejecutarse como root."
    exit 1
fi

# 'command -v' comprueba si existe un programa; si no existe, instalamos Samba
if ! command -v smbd > /dev/null; then
    echo "Samba no está instalado. Instalando..."
    apt-get update
    apt-get install -y samba
fi

read -p "Nombre de la carpeta a compartir: " nombre

# Solo permitimos letras, números, guiones y guiones bajos
if ! [[ "$nombre" =~ ^[A-Za-z0-9_-]+$ ]]; then
    echo "Error: nombre no válido (usa solo letras, números, - y _)."
    exit 1
fi

ruta="$base/$nombre"

# Creamos la carpeta y le damos todos los permisos (777 = leer, escribir y ejecutar para todos)
mkdir -p "$ruta"
chmod 777 "$ruta"
echo "Carpeta creada: $ruta"

# Si ya existe una sección con ese nombre en smb.conf, no la repetimos
if grep -q "^\[$nombre\]" "$conf"; then
    echo "La carpeta $nombre ya estaba compartida en $conf."
else
    # >> añade al final del fichero; el bloque entre EOF y EOF se escribe tal cual
    cat >> "$conf" << EOF

[$nombre]
   path = $ruta
   browseable = yes
   writable = yes
   guest ok = yes
   create mask = 0777
   directory mask = 0777
EOF
    echo "Sección [$nombre] añadida a $conf."
fi

# Reiniciamos el servicio para que lea la nueva configuración
systemctl restart smbd
echo "Servicio Samba reiniciado. Carpeta compartida para toda la red."
