#!/usr/bin/env bash
# list_scheduled.sh – Muestra crontabs y timers de forma segura y eficiente

set -euo pipefail

# Asegurar un PATH limpio y seguro en lugar de rutas absolutas no portables
export PATH="/usr/sbin:/usr/bin:/sbin:/bin"

# Determinar si somos root
is_root=false
if [[ $(id -u) -eq 0 ]]; then
  is_root=true
fi

printf "=== User crontabs ===\n"
if [ "$is_root" = true ]; then
  # Si es root, listar crontabs de usuarios reales (UID 0 o >= 1000)
  while IFS=: read -r user _ uid _ _ _ shell; do
    # Validar nombre de usuario por seguridad
    [[ "$user" =~ ^[a-zA-Z0-9._-]+$ ]] || continue
    
    # Filtrar usuarios del sistema (excepto root)
    if [[ "$uid" -ne 0 && "$uid" -lt 1000 ]]; then
      continue
    fi
    
    # Omitir usuarios especiales sin shell o con nologin/false
    if [[ "$shell" =~ (nologin|false)$ ]]; then
      continue
    fi

    crontab_out=$(crontab -u "$user" -l 2>/dev/null || true)
    if [[ -n "$crontab_out" ]]; then
      printf "User: %s\n" "$user"
      echo "$crontab_out"
      echo
    fi
  done < /etc/passwd
else
  # Si no es root, solo mostrar el crontab del usuario actual
  current_user=$(id -un)
  printf "User: %s (Usuario actual)\n" "$current_user"
  crontab -l 2>/dev/null || echo "(sin crontab o sin permisos)"
  echo
  echo "Nota: Ejecuta el script como root para listar crontabs de otros usuarios."
  echo
fi

printf "=== System-wide cron directories ===\n"
ls -la /etc/cron* 2>/dev/null || echo "No se encontraron directorios cron."
echo

printf "=== /etc/crontab ===\n"
cat /etc/crontab 2>/dev/null || echo "Archivo /etc/crontab no disponible."
echo

printf "=== systemd timers ===\n"
if command -v systemctl >/dev/null 2>&1; then
  systemctl list-timers --no-legend --all 2>/dev/null || echo "Error al listar timers de systemd."
else
  echo "systemctl no disponible en este sistema."
fi