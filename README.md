# Linux Admin Toolkit

A practical starter kit of scripts and tools for managing and monitoring Linux servers.

## Current Script: `health_check.sh`
This script collects a quick system health report covering:
- System uptime and load average (`uptime`).
- Memory usage (`free -h`).
- Disk space usage (`df -h`).
- Top 5 CPU-consuming processes (`ps`).
- Recent failed SSH login attempts over the last 24 hours (if permissions allow).

## Usage
```bash
chmod +x health_check.sh
./health_check.sh
