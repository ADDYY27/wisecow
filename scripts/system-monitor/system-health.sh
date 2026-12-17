#!/bin/bash

# System Health Monitoring Script

# Log directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/system-health.log"

# Monitoring thresholds
CPU_WARNING=70
CPU_CRITICAL=90

MEMORY_WARNING=70
MEMORY_CRITICAL=90

DISK_WARNING=70
DISK_CRITICAL=90

# Create log directory if it does not exist
mkdir -p "$LOG_DIR"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "======================================"
echo "       SYSTEM HEALTH MONITOR"
echo "======================================"

echo "Check started at: $(date)"

# CPU Monitoring Function
check_cpu() {
    echo ""
    echo "----- CPU HEALTH -----"

    CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed 's/.*, *\([0-9.]*\)%* id.*/\1/')

    CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.2f", 100-idle}')

    echo "CPU Usage: ${CPU_USAGE}%"

    if awk -v usage="$CPU_USAGE" -v critical="$CPU_CRITICAL" 'BEGIN {exit !(usage >= critical)}'; then
        echo "CRITICAL: CPU usage is very high!"
    elif awk -v usage="$CPU_USAGE" -v warning="$CPU_WARNING" 'BEGIN {exit !(usage >= warning)}'; then
        echo "WARNING: CPU usage is high!"
    else
        echo "OK: CPU usage is normal."
    fi
}

# Execute CPU monitoring
check_cpu

# Memory Monitoring Function
check_memory() {
    echo ""
    echo "----- MEMORY HEALTH -----"

    MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.2f", ($2-$7)/$2*100}')

    echo "Memory Usage: ${MEMORY_USAGE}%"

    if awk -v usage="$MEMORY_USAGE" -v critical="$MEMORY_CRITICAL" 'BEGIN {exit !(usage >= critical)}'; then
        echo "CRITICAL: Memory usage is very high!"
    elif awk -v usage="$MEMORY_USAGE" -v warning="$MEMORY_WARNING" 'BEGIN {exit !(usage >= warning)}'; then
        echo "WARNING: Memory usage is high!"
    else
        echo "OK: Memory usage is normal."
    fi
}

# Execute Memory monitoring
check_memory

# Disk Monitoring Function
check_disk() {
    echo ""
    echo "----- DISK HEALTH -----"

    DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

    echo "Root Disk Usage: ${DISK_USAGE}%"

    if [ "$DISK_USAGE" -ge "$DISK_CRITICAL" ]; then
        echo "CRITICAL: Disk usage is very high!"
    elif [ "$DISK_USAGE" -ge "$DISK_WARNING" ]; then
        echo "WARNING: Disk usage is high!"
    else
        echo "OK: Disk usage is normal."
    fi
}

# Execute Disk monitoring
check_disk

# Top Processes Monitoring
check_processes() {
    echo ""
    echo "----- TOP 5 CPU-CONSUMING PROCESSES -----"

    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6
}

# Execute process monitoring
check_processes
