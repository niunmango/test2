# System Administration Scripts

A collection of useful Bash scripts for system administration tasks.

## Scripts

### archivos_mayores.sh
Find the largest files in a directory.

**Usage:** `./archivos_mayores.sh [directory]`
- If no directory is specified, uses the current directory
- Shows the top 10 largest files by size

### list_scheduled.sh
List scheduled tasks and cron jobs.

**Usage:** `./list_scheduled.sh`
- Shows user crontabs for all system users
- Lists system-wide cron directories
- Displays contents of /etc/crontab
- Shows active systemd timers

### top10.sh
Find the top 10 largest files with human-readable sizes.

**Usage:** `./top10.sh [directory]`
- If no directory is specified, uses the current directory
- Shows file sizes in appropriate units (B, K, M, G)
- Sorts files by size in descending order

## Requirements
- Bash shell
- Standard Linux utilities (du, sort, find, bc, crontab, systemctl)

## License
MIT