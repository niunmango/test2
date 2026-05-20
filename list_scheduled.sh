#!/usr/bin/env bash
# list_scheduled.sh – muestra crontabs y timers de forma segura y eficiente

set -euo pipefail
shopt -s nullglob

# Rutas absolutas (evitan hijacking del PATH)
CRONTAB="/usr/bin/crontab"
CAT="/bin/cat"
LS="/bin/ls"
CUT="/usr/bin/cut"
SYSTEMCTL="/usr/bin/systemctl"
AWK="/usr/bin/awk"

printf "=== User crontabs ===\n"
while IFS=: read -r user _; do
    # Ignorar usuarios sin shell válido (system accounts)
    [[ $user == nobody || $user == root ]] && continue
    # Validar nombre de usuario (solo alfanumérico, _, - y .)
    [[ $user =~ ^[a-zA-Z0-9._-]+$ ]] || continue

    printf "User: %s\n" "$user"
    if $CRONTAB -u "$user" -l 2>/dev/null; then
        :   # salida ya mostrada
    else
        echo "(sin crontab)"
    fi
    echo
done < /etc/passwd

printf "=== System‑wide cron directories ===\n"
$LS -la /etc/cron* 2>/dev/null || echo "No cron directories found."

printf "=== /etc/crontab ===\n"
$CAT /etc/crontab 2>/dev/null || echo "Archivo /etc/crontab no disponible."

printf "=== systemd timers ===\n"
if $SYSTEMCTL list-timers --no-legend --all 2>/dev/null; then
    :   # todo bien
else
    echo "systemctl no disponible o no tiene permisos."
fi