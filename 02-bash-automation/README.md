# 02 Bash automation

Scripts for the jobs a cloud or DevOps engineer repeats every day: users, backups, service checks, disk alerts and scheduled maintenance.

## What I practised
- Shebang, variables, `read`, arithmetic, `if` / `elif`, `for`, `while` / `until`, functions with `local` and return codes
- Exit codes, `set -euo pipefail`, `trap ... ERR`, input checks and "skip if already done" logic
- Scheduling with `cron` (`crontab -e`, the five time fields, logging to a file) and log rotation with `logrotate`
- Retention: deleting old backups with `find -mtime +7 -delete`

| Script | What it does |
|---|---|
| [create-user.sh](create-user.sh) | Validates a username and creates the user with a home folder |
| [backup-files.sh](backup-files.sh) | Copies files into a dated backup folder, skips anything that is not a file |
| [service-check.sh](service-check.sh) | Checks services with a function, starts the ones that are down and waits for them |
| [site-check.sh](site-check.sh) | Checks websites answer 2xx/3xx; exits 1 on any failure |
| [path-type.sh](path-type.sh) | File, directory or missing |
| [backup-with-retention.sh](backup-with-retention.sh) | Nightly tar.gz for cron, keeps 7 days, logs every run |
| [disk-alert.sh](disk-alert.sh) | Warns when a filesystem passes 80% |
| [setup-workspace.sh](setup-workspace.sh) | Error handling: input checks, idempotent folder and git clone, `trap` on errors |

All scripts pass ShellCheck in this repo's CI.
