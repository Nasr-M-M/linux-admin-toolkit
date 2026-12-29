# Troubleshooting Notes

## 1. Disk Space Full on `/`
- **Symptom:** Application fails to write logs; `df -h` shows `/` at 100%.
- **Check:** `du -sh /var/log/* | sort -h`
- **Root Cause:** Unrotated log files consumed available storage.
- **Fix:** Archived/removed old rotated logs and restarted the affected service.
- **Prevention:** Configure `logrotate` and add a disk usage alert threshold (e.g., 85%).

## 2. Service Failed to Start
- **Symptom:** `systemctl status nginx` shows `failed`.
- **Check:** `journalctl -u nginx -n 30 --no-pager`
- **Root Cause:** Syntax error in configuration file after manual edit.
- **Fix:** Ran `nginx -t`, fixed the typo, and ran `systemctl restart nginx`.
- **Prevention:** Always validate config files before reloading/restarting services.

## 3. SSH Permission Denied
- **Symptom:** `Permission denied (publickey)` when connecting to server.
- **Check:** `ls -la ~/.ssh` and `journalctl -u ssh -n 20`
- **Root Cause:** Incorrect permissions on `~/.ssh/authorized_keys`.
- **Fix:** Set `chmod 700 ~/.ssh` and `chmod 600 ~/.ssh/authorized_keys`.
- **Prevention:** Document key provisioning steps and avoid manual edits when possible.
