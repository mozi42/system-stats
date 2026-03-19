#!/bin/bash
# System stats: temperature, CPU, memory, disk, top processes

echo "=== System Stats ==="

# Temperature (Pi-specific)
TEMP=$(vcgencmd measure_temp 2>/dev/null | sed 's/temp=//' | sed "s/'C/°C/")
if [ -z "$TEMP" ]; then
    # Fallback for non-Pi or if vcgencmd fails
    TEMP=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null)
    if [ -n "$TEMP" ]; then
        TEMP=$((TEMP / 1000))"°C"
    else
        TEMP="unavailable"
    fi
fi
echo "Temperature: $TEMP"

# CPU usage (averaged over 2 snapshots for stability)
CPU=$(top -bn2 -d0.5 | grep "Cpu(s)" | tail -1 | sed 's/.*, *\([0-9.]*\)%* id.*/\1/' | awk '{print 100 - $1}')
echo "CPU usage: ${CPU:-?}%"

# Load average
LOAD=$(uptime | sed 's/.*load average: //' | sed 's/, / /g')
echo "Load (1m 5m 15m): $LOAD"

# Memory
free -h | grep "Mem:" | awk '{print "Memory: " $3 " used / " $2 " total"}'

# Disk (root filesystem)
df -h / | tail -1 | awk '{print "Disk (/): " $3 " used / " $2 " available (" $5 " used)"}'

# Top processes by CPU (using args for full command)
echo ""
echo "Top 7 by CPU:"
printf "  %-6s %6s %6s %s\n" "PID" "CPU%" "MEM%" "PROCESS"
echo "  --------------------------------------------------------------------------------"
ps -eo pid,%cpu,%mem,args --sort=-%cpu | head -8 | tail -7 | awk '{printf "  %-6s %6s %6s %s\n", $1, $2"%", $3"%", substr($0, index($0,$4))}'

# Top processes by memory
echo ""
echo "Top 7 by MEM:"
printf "  %-6s %6s %6s %s\n" "PID" "CPU%" "MEM%" "PROCESS"
echo "  --------------------------------------------------------------------------------"
ps -eo pid,%cpu,%mem,args --sort=-%mem | head -8 | tail -7 | awk '{printf "  %-6s %6s %6s %s\n", $1, $2"%", $3"%", substr($0, index($0,$4))}'

echo "=================="
