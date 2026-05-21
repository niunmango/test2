#!/usr/bin/env bash
# servicio_manager.sh - Administra y arranca servicios systemd de forma segura
# Usage: ./servicio_manager.sh service1 service2 service3 ...

set -euo pipefail

# Asegurar PATH seguro
export PATH="/usr/sbin:/usr/bin:/sbin:/bin"

# Validar que tengamos argumentos
if [[ $# -eq 0 ]]; then
  echo "Uso: $0 <servicio1> [<servicio2> ...]" >&2
  exit 1
fi

# Validar si systemctl está disponible
if ! command -v systemctl >/dev/null 2>&1; then
  echo "Error: systemctl no está disponible en este sistema." >&2
  exit 1
fi

# Validar privilegios de root (necesario para start/enable)
if [[ $(id -u) -ne 0 ]]; then
  echo "Error: Este script debe ejecutarse como root (o con sudo) para modificar servicios." >&2
  exit 1
fi

# Expresión regular para validar nombres de servicio seguros de systemd
# Permite caracteres alfanuméricos, guiones, guiones bajos, puntos, arrobas y barras diagonales.
SERVICE_REGEX='^[a-zA-Z0-9._@/-]+$'

echo "Verificando servicios..."

for srv in "$@"; do
  if [[ ! "$srv" =~ $SERVICE_REGEX ]]; then
    echo "Advertencia: El nombre de servicio '$srv' contiene caracteres no válidos. Omitiendo." >&2
    continue
  fi

  # Verificar si el servicio está enmascarado (masked)
  unit_file_state=$(systemctl is-enabled "$srv" 2>/dev/null || echo "error")
  if [[ "$unit_file_state" == "masked" ]]; then
    echo "Advertencia: El servicio '$srv' está enmascarado (masked). No se puede iniciar ni habilitar." >&2
    continue
  fi

  # Determinar estado
  if systemctl is-enabled --quiet "$srv" 2>/dev/null; then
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
    echo "Habilitando y arrancando $srv..."
    if systemctl enable "$srv" && systemctl start "$srv"; then
      echo "$srv habilitado e iniciado."
    else
      echo "Error al habilitar o iniciar $srv." >&2
    fi
  fi
done

echo
echo "Estado final de los servicios:"
for srv in "$@"; do
  if [[ ! "$srv" =~ $SERVICE_REGEX ]]; then
    continue
  fi
  is_active=$(systemctl is-active --quiet "$srv" && echo "activo" || echo "inactivo")
  echo "$srv: $is_active"
done