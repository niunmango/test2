#!/usr/bin/env bash
# archivos_mayores.sh - Encuentra los archivos/directorios más grandes

set -euo pipefail

# Asegurar PATH seguro
export PATH="/usr/sbin:/usr/bin:/sbin:/bin"

dir="${1:-.}"

if [[ ! -d "$dir" ]]; then
  echo "Error: '$dir' no es un directorio válido." >&2
  exit 1
fi

# Si el directorio empieza con un guión, añadir ./ para evitar problemas con opciones de du
if [[ "$dir" == -* ]]; then
  dir="./$dir"
fi

du -ah -- "$dir" 2>/dev/null | sort -rh | head -n 10