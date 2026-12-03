#!/bin/bash
# ejercicio3.sh - Crea una página web con título, cabecera y mensaje
# Uso: ./ejercicio3.sh <fichero.html> <título> <cabecera> <mensaje>

if [ "$#" -ne 4 ]; then
    echo "Error: número de parámetros incorrecto."
    echo "Sintaxis: $0 <fichero.html> \"<título>\" \"<cabecera>\" \"<mensaje>\""
    exit 1
fi

FICHERO=$1
TITULO=$2
CABECERA=$3
MENSAJE=$4

if [ -e "$FICHERO" ]; then
    echo "Error: el fichero $FICHERO ya existe."
    exit 1
fi

cat > "$FICHERO" <<HTML
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>$TITULO</title>
</head>
<body>
    <h1>$CABECERA</h1>
    <p>$MENSAJE</p>
</body>
</html>
HTML

echo "Página creada en $FICHERO"
