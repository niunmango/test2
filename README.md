# System Administration Scripts

A collection of useful, secure, and performant Bash scripts for system administration tasks.

## Scripts

### archivos_mayores.sh
Find the largest files and directories in a directory.

**Usage:** `./archivos_mayores.sh [directory]`
- If no directory is specified, uses the current directory.
- Shows the top 10 largest files or directories by size.
- Handles directory names safely (including those starting with hyphens).

### list_scheduled.sh
List scheduled tasks, cron jobs, and systemd timers.

**Usage:** `./list_scheduled.sh`
- Shows user crontabs (runs for all users if executed as root/sudo, or only for the current user if run as a regular user).
- Lists system-wide cron directories.
- Displays contents of `/etc/crontab`.
- Shows active systemd timers.

### servicio_manager.sh
Manage and start systemd services safely.

**Usage:** `sudo ./servicio_manager.sh <service1> [<service2> ...]`
- Requires root privileges (`sudo`).
- Validates systemd service names using strict regex filters.
- Checks if services are active/enabled, and automatically starts/enables them.
- Detects masked services and alerts the user without crashing.

### top10.sh
Find the top 10 largest files with human-readable sizes (optimized version).

**Usage:** `./top10.sh [directory]`
- If no directory is specified, uses the current directory.
- Shows file sizes in appropriate units (B, K, M, G) with decimal precision.
- Sorts files by size in descending order.
- Highly optimized: uses `find -printf` and a single `awk` process instead of slow loops with subprocesses.

## Requirements
- Bash shell
- Standard Linux utilities (`du`, `sort`, `find`, `awk`, `crontab`, `systemctl`)

## License
MIT