#!/usr/bin/env bash
set -euo pipefail

echo "=========================================="
echo "Linux Health Check - $(hostname)"
echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=========================================="

echo ""
echo "[1] Uptime & Load Average:"
uptime

echo ""
echo "[2] Memory Usage:"
free -h

echo ""
echo "[3] Disk Usage (Root & Mounts):"
df -h --exclude-type=tmpfs --exclude-type=devtmpfs

echo ""
echo "[4] Top 5 CPU Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "[5] Failed SSH Logins (if journalctl available):"
if command -v journalctl >/dev/null 2>&1; then
  journalctl -u ssh -u sshd --since "24 hours ago" 2>/dev/null | grep -i "failed" | tail -n 5 || echo "No recent failures found or access restricted."
else
  echo "journalctl not available."
fi
