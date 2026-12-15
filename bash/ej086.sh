#!/bin/bash

# Variable global: se puede ver y cambiar desde cualquier sitio
global="Soy global"

probar() {
    # 'local' crea una variable que solo existe dentro de la función
    local mi_local="Soy local"
    # Sin 'local', esto cambia la variable global
    global="Global modificada por la función"

    echo "Dentro:  global = $global"
    echo "Dentro:  mi_local = $mi_local"
}

echo "Antes:   global = $global"
echo "Antes:   mi_local = $mi_local"

probar

echo "Después: global = $global"
# mi_local ya no existe fuera de la función, así que sale vacía
echo "Después: mi_local = $mi_local"
