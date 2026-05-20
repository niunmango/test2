#!/usr/bin/env bash
# servicio_manager.sh
# Usage: ./servicio_manager.sh service1 service2 service3 ...

set -euo pipefail

if [[ $# -eq 0 ]]; then
  echo "Uso: $0 <servicio1> [<servicio2> ...]"
  exit 1
fi

echo "Verificando servicios..."

for srv in "$@"; do
  if systemctl is-enabled --quiet "$srv"; then
    status=$(systemctl is-active --quiet "$srv" && echo "activo" || echo "inactivo")
  else
    status="no habilitado"
  fi

  echo "$srv: $status"

  if [[ "$status" == "inactivo" ]]; then
    echo "Iniciando $srv..."
    if systemctl start "$srv"; then
      echo "$srv iniciado correctamente."
    else
      echo "Error al iniciar $srv." >&2
    fi
  elif [[ "$status" == "no habilitado" ]]; then
    echo "Rehabilitando y arrancando $srv..."
    if systemctl enable "$srv" && systemctl start "$srv"; then
      echo "$srv habilitado e iniciado."
    else
      echo "Error al habilitar o iniciar $srv." >&2
    fi
  fi
done

echo "Estado final de los servicios:"
for srv in "$@"; do
  is_active=$(systemctl is-active --quiet "$srv" && echo "activo" || echo "inactivo")
  echo "$srv: $is_active"
done