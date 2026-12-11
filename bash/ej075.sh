#!/bin/bash

# IFS=: hace que 'read' separe cada línea por los dos puntos (:)
# En /etc/passwd el campo 1 es el usuario y el campo 3 es el UID
while IFS=: read -r usuario clave uid resto; do
    # -ge significa "mayor o igual que" (>=)
    if [ "$uid" -ge 1000 ]; then
        echo "$usuario (UID: $uid)"
    fi
done < /etc/passwd
