#!/bin/bash
# gestor.sh - Programa con menú: buscar fichero, crear fichero y lista de la compra

# Lista de la compra: es un array global, así se conserva mientras el programa está abierto
lista_compra=()

# ---------------------------------------------------------
# Opción 1: busca un fichero en todo el sistema y cuenta sus vocales
# ---------------------------------------------------------
buscar_fichero() {
    read -p "Nombre del fichero a buscar: " nombre_buscado

    # Si el usuario no escribe nada, volvemos al menú
    if [ -z "$nombre_buscado" ]; then
        echo "No has escrito ningún nombre."
        return
    fi

    # find / busca en todo el sistema; 2>/dev/null oculta los errores de permisos
    # head -n 1 se queda solo con el primer resultado
    ruta_encontrada=$(find / -type f -name "$nombre_buscado" 2>/dev/null | head -n 1)

    if [ -z "$ruta_encontrada" ]; then
        echo "No se ha encontrado el fichero '$nombre_buscado'."
        return
    fi

    echo "Fichero encontrado: $ruta_encontrada"

    # grep -o muestra cada vocal en una línea distinta; -i ignora mayúsculas; -a trata todo como texto
    # wc -l cuenta las líneas, es decir, cuántas vocales hay
    total_vocales=$(grep -o -i -a '[aeiouáéíóú]' "$ruta_encontrada" | wc -l)
    echo "El fichero tiene $total_vocales vocales."
}

# ---------------------------------------------------------
# Opción 2: crea un fichero con el nombre y tamaño indicados
# ---------------------------------------------------------
crear_fichero() {
    read -p "Nombre del fichero [fichero.txt]: " nombre_fichero
    read -p "Tamaño en bytes [1024]: " tamano_fichero

    # ${variable:-valor} usa 'valor' si la variable está vacía (valores por defecto)
    nombre_fichero=${nombre_fichero:-fichero.txt}
    tamano_fichero=${tamano_fichero:-1024}

    # Comprobamos que el tamaño sea un número
    if ! [[ "$tamano_fichero" =~ ^[0-9]+$ ]]; then
        echo "Error: el tamaño debe ser un número."
        return
    fi

    # head -c lee tantos bytes como se indique de /dev/zero (que solo da ceros)
    head -c "$tamano_fichero" /dev/zero > "$nombre_fichero"
    echo "Fichero '$nombre_fichero' creado con $tamano_fichero bytes."
}

# ---------------------------------------------------------
# Opción 3: lista de la compra sin duplicados y con contador
# ---------------------------------------------------------
lista_de_la_compra() {
    echo "Escribe los productos (deja la línea vacía para terminar):"

    while true; do
        read -p "Producto: " producto

        # Línea vacía: terminamos de añadir productos
        if [ -z "$producto" ]; then
            break
        fi

        # ${producto,,} pasa el texto a minúsculas para que "Leche" y "leche" sean lo mismo
        producto=${producto,,}

        # Buscamos si el producto ya está en la lista
        repetido="no"
        for elemento in "${lista_compra[@]}"; do
            if [ "$elemento" = "$producto" ]; then
                repetido="si"
            fi
        done

        if [ "$repetido" = "si" ]; then
            echo "'$producto' ya estaba en la lista."
        else
            # += añade un elemento nuevo al final del array
            lista_compra+=("$producto")
        fi
    done

    echo ""
    echo "--- Lista de la compra ---"
    for elemento in "${lista_compra[@]}"; do
        echo "- $elemento"
    done
    # ${#lista_compra[@]} es el número de elementos del array
    echo "Total de elementos: ${#lista_compra[@]}"
}

# ---------------------------------------------------------
# Programa principal: menú repetitivo
# ---------------------------------------------------------
opcion=""

# Mientras la opción NO sea "0", seguimos mostrando el menú
while [ "$opcion" != "0" ]; do
    echo ""
    echo "===== GESTOR ====="
    echo "1) Buscar un fichero y contar sus vocales"
    echo "2) Crear un fichero"
    echo "3) Lista de la compra"
    echo "0) Salir"
    read -p "Elige una opción: " opcion

    case "$opcion" in
        1) buscar_fichero ;;
        2) crear_fichero ;;
        3) lista_de_la_compra ;;
        0) echo "Saliendo..." ;;
        *) echo "Opción incorrecta." ;;
    esac
done
