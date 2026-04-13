#!/bin/bash

# ===== CONFIG =====
TOKEN="8741783828:AAFJ6Xumo92yXG1voG5N1ARtxqt59oNx9JE"
CHAT_ID="6339177636"
LOG_FILE="$HOME/logs/monitor.log"

CPU_THRESHOLD=70
DISK_THRESHOLD=80
MAX_RETRY=3

log() {
  echo "$(date) - $1" | tee -a "$LOG_FILE"
}

send_alert() {
  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$1"
}

log "Script started"

# ===== CPU CHECK =====
cpu=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')
cpu_int=${cpu%.*}

if [ "$cpu_int" -gt "$CPU_THRESHOLD" ]; then
  msg="⚠️ CPU High: $cpu_int%"
  log "$msg"
  send_alert "$msg"
fi

# ===== DISK CHECK =====
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$disk" -gt "$DISK_THRESHOLD" ]; then
  msg="⚠️ Disk High: $disk%"
  log "$msg"
  send_alert "$msg"
fi

# ===== SERVER CHECK (PARALLEL) =====
check_server() {
  server=$1
  count=1

  while [ $count -le $MAX_RETRY ]
  do
    ping -c 1 $server > /dev/null

    if [ $? -eq 0 ]; then
      log "✅ $server reachable"
      return
    fi

    ((count++))
    sleep 2
  done

  msg="🚨 $server DOWN after $MAX_RETRY attempts!"
  log "$msg"
  send_alert "$msg"
}

# Run parallel checks
check_server google.com &
check_server amazon.com &
check_server abcxyz.com &

wait

log "Monitoring completed"
