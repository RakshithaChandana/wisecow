#!/usr/bin/env bash
# Checks CPU, memory, disk and processes.
CPU_LIMIT=${CPU_LIMIT:-80}
MEM_LIMIT=${MEM_LIMIT:-80}
DISK_LIMIT=${DISK_LIMIT:-80}
PROC_LIMIT=${PROC_LIMIT:-500}
LOG=health.log

check() {  
  if [ "$2" -gt "$3" ]; then
    echo "$(date '+%F %T') ALERT: $1 is $2 (limit $3)" | tee -a "$LOG"
  else
    echo "$(date '+%F %T') OK: $1 is $2" | tee -a "$LOG"
  fi
}


cpu=$(LC_ALL=C top -bn2 -d1 | grep '%Cpu' | tail -1 | sed 's/.*, *\([0-9.]*\)[ %]*id.*/\1/' | awk '{printf "%d", 100 - $1}')
mem=$(free | awk '/^Mem:/ {printf "%d", ($2 - $7) * 100 / $2}')
disk=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')
procs=$(ps -e --no-headers | wc -l)

check "CPU %" "$cpu" "$CPU_LIMIT"
check "Memory %" "$mem" "$MEM_LIMIT"
check "Disk %" "$disk" "$DISK_LIMIT"
check "Processes" "$procs" "$PROC_LIMIT"