#!/bin/bash
# ejercicio1.sh - Añade un puerto de escucha (Listen) a Apache
# Uso: sudo ./ejercicio1.sh <puerto>
FICHERO=/etc/apache2/ports.conf

if [ "$#" -ne 1 ]; then
    echo "Error: número de parámetros incorrecto. Debe especificar el puerto."
    echo "Sintaxis: $0 <puerto>"
    exit 1
fi

PUERTO=$1
if ! [[ "$PUERTO" =~ ^[0-9]+$ ]] || [ "$PUERTO" -lt 1 ] || [ "$PUERTO" -gt 65535 ]; then
    echo "Error: '$PUERTO' no es un puerto válido (1-65535)."
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "Error: el script debe ejecutarse como root (sudo)."
    exit 1
fi

if grep -qE "^[[:space:]]*Listen[[:space:]]+([0-9.:]*:)?$PUERTO[[:space:]]*$" "$FICHERO"; then
    echo "El puerto $PUERTO ya está presente en $FICHERO. No se hace nada."
    exit 0
fi

echo "Puerto $PUERTO no encontrado. Copia de seguridad en $FICHERO.bak"
cp "$FICHERO" "$FICHERO.bak"
echo "Añadiendo 'Listen $PUERTO' a $FICHERO"
sed -i "/^Listen 80$/a Listen $PUERTO" "$FICHERO"
grep -q "^Listen $PUERTO$" "$FICHERO" || echo "Listen $PUERTO" >> "$FICHERO"

if apache2ctl configtest 2>/dev/null; then
    echo "Configuración correcta. Reiniciando Apache..."
    systemctl restart apache2 && echo "Apache escucha ahora también en el puerto $PUERTO."
else
    echo "Error en la configuración. Se restaura la copia de seguridad."
    cp "$FICHERO.bak" "$FICHERO"
    exit 1
fi
