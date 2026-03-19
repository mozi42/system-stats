---
name: system-stats
description: Reports Pi system health: CPU temp, usage, load, memory, disk, and top processes. Uses a bash script with vcgencmd and standard Linux tools. Use when you need a quick snapshot of host resource state.
version: 1
tags: [cli, monitoring, rpi, system]
metadata:
  git_remote: git@github.com:mozi42/system-stats.git
  git_remote_name: origin
  managed_by: mozi
---

# system-stats

Quick host health snapshot for the Raspberry Pi 5. Outputs a single readable report to stdout.

## Usage

```bash
bash skills/system-stats/scripts/system-stats.sh
```

## Output includes

- CPU temperature (via `vcgencmd`, falls back to `/sys/class/thermal`)
- CPU usage % (averaged over 2 samples)
- Load average (1m / 5m / 15m)
- Memory (used / total)
- Disk usage on `/`
- Top 7 processes by CPU
- Top 7 processes by memory

## Notes

- Designed for Raspberry Pi 5 (ARM64, Debian). Works on other Linux but `vcgencmd` temp is Pi-only.
- No dependencies beyond standard Linux tools (`bash`, `top`, `free`, `df`, `ps`, `vcgencmd`).
