#!/usr/bin/env bash
# top10.sh - Encuentra los 10 archivos más grandes en un directorio con formato legible

set -euo pipefail

# Asegurar PATH seguro
export PATH="/usr/sbin:/usr/bin:/sbin:/bin"

dir="${1:-.}"

if [[ ! -d "$dir" ]]; then
  echo "Error: '$dir' no es un directorio válido." >&2
  exit 1
fi

# Si el directorio empieza con un guión, añadir ./ para evitar problemas con parámetros de find
if [[ "$dir" == -* ]]; then
  dir="./$dir"
fi

# Buscar archivos, ordenar por tamaño, tomar los 10 primeros y darles formato en un solo awk
find "$dir" -type f -printf "%s\t%p\n" 2>/dev/null |
  sort -rn |
  head -n 10 |
  awk '
  BEGIN { FS="\t" }
  {
    size = $1
    p = index($0, "\t")
    file = substr($0, p + 1)
    
    if (size >= 1073741824) {
      printf "%.2fG\t%s\n", size / 1073741824, file
    } else if (size >= 1048576) {
      printf "%.2fM\t%s\n", size / 1048576, file
    } else if (size >= 1024) {
      printf "%.2fK\t%s\n", size / 1024, file
    } else {
      printf "%dB\t%s\n", size, file
    }
  }
  '
