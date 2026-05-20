#!/bin/bash
echo "=== User crontabs ==="
for user in $(cut -f1 -d: /etc/passwd); do
    echo "User: $user"
    crontab -u "$user" -l 2>/dev/null
    echo
done
echo "=== System-wide cron directories ==="
ls -la /etc/cron* 2>/dev/null
echo "=== /etc/crontab ==="
cat /etc/crontab 2>/dev/null
echo "=== systemd timers ==="
systemctl list-timers 2>/dev/null