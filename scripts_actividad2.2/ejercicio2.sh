#!/bin/bash
# ejercicio2.sh - Añade un dominio y su IP al fichero hosts
# Uso: sudo ./ejercicio2.sh <dominio> <ip>
FICHERO=/etc/hosts

if [ "$#" -ne 2 ]; then
    echo "Error: número de parámetros incorrecto. Debe especificar el dominio y la IP."
    echo "Sintaxis: $0 <dominio> <ip>"
    exit 1
fi

DOMINIO=$1
IP=$2

if ! [[ "$IP" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    echo "Error: '$IP' no es una dirección IPv4 válida."
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "Error: el script debe ejecutarse como root (sudo)."
    exit 1
fi

# Buscamos el dominio como palabra completa (ignorando comentarios)
if grep -v '^[[:space:]]*#' "$FICHERO" | grep -qw -- "$DOMINIO"; then
    echo "El dominio $DOMINIO ya existe en $FICHERO:"
    grep -w -- "$DOMINIO" "$FICHERO"
    exit 1
fi

cp "$FICHERO" "$FICHERO.bak"
echo -e "$IP\t$DOMINIO" >> "$FICHERO"
echo "Añadido: $IP -> $DOMINIO"
