# 01 Linux administration

Ubuntu server administration on local VMs and AWS EC2: files, users, permissions, storage, services, networking and logs.

## What I practised

| Area | What I did | File |
|---|---|---|
| File system and navigation | Linux directory layout (`/etc`, `/var/log`, `/home`, `/usr`), absolute vs relative paths, `vim` / `nano` | |
| Users and groups | `adduser`, `passwd`, `groupadd`, `usermod -aG`, `gpasswd -d`, `userdel`, checked `/etc/passwd` and `/etc/group` | [onboard-team.sh](scripts/onboard-team.sh) |
| Permissions | `chmod` numeric and symbolic (700 scripts, 644 configs, 600 SSH keys), `chown user:group`, least privilege | [onboard-team.sh](scripts/onboard-team.sh) |
| Client data isolation | One group and one 770 folder per client, then a dated `tar.gz` of every client's reports | [client-isolation.sh](scripts/client-isolation.sh) |
| Compression and archives | `gzip`, `bzip2`, `zip`/`unzip`, `tar -czf / -cjf / -tvf / -xzf -C` with a full restore check | [backup-restore-drill.sh](scripts/backup-restore-drill.sh) |
| Links | Soft vs hard links, inodes (`ls -li`), what survives when the original is deleted | [links-demo.sh](scripts/links-demo.sh) |
| System and services | `free`, `df`, `top`/`htop`, `vmstat`, `ps aux`, `kill`, `apt`, `systemctl start/stop/enable/status` | [system-health.sh](scripts/system-health.sh) |
| Storage on AWS | Attached an EBS volume to EC2: `lsblk`, `fdisk`, `mkfs.ext4`, `mount`, persistent mount in `/etc/fstab` with the UUID from `blkid`, tested with `mount -a` and a reboot | [ebs-volume.md](ebs-volume.md) |
| Networking | `ip a`, `ip route`, `ping`, `ss -tuln`, `curl`, `wget`, `traceroute`, `nslookup`/`dig`, UFW firewall rules | [network-check.sh](scripts/network-check.sh) |
| Log analysis | `grep -i -n -r -v -c -E`, `awk` fields, conditions, `BEGIN`/`END`, sums, `NR`/`NF`, `sed` substitutions, `cut -d -f` on CSV and logs | [log-report.sh](scripts/log-report.sh) |
| Finding files | `find -name -mtime -size -perm -empty`, `locate` with `updatedb` | [find-files.sh](scripts/find-files.sh) |

## Try it

```bash
cd 01-linux-administration
./scripts/log-report.sh sample-logs/access.log sample-logs/auth.log
./scripts/backup-restore-drill.sh
./scripts/links-demo.sh
```

`onboard-team.sh` and `client-isolation.sh` change users and folders, so run them only on a test VM.
