#!/bin/bash

# ===== CONFIG =====
TOKEN="8#!/bin/bash

# ===== CONFIG =====
TOKEN="#!/bin/bash

# ===== CONFIG =====
TOKEN="YOUR_TOKEN"
CHAT_ID="6339177636"
LOG_FILE="$HOME/logs/monitor.log"

CPU_THRESHOLD=70
DISK_THRESHOLD=80
MAX_RETRY=3

# ===== LOG FUNCTION =====
log() {
  echo "$(date) - $1" >> "$LOG_FILE"
}

log "Script started"

# ===== CPU CHECK =====
cpu=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')
cpu_int=${cpu%.*}

if [ "$cpu_int" -gt "$CPU_THRESHOLD" ]; then
  msg="⚠️ High CPU Usage: $cpu_int%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== DISK CHECK =====
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$disk" -gt "$DISK_THRESHOLD" ]; then
  msg="⚠️ High Disk Usage: $disk%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== SERVER CHECK =====
count=1

while [ $count -le $MAX_RETRY ]
do
  ping -c 1 google.com > /dev/null

  if [ $? -eq 0 ]; then
    log "Server reachable on attempt $count"
    break
  fi

  log "Attempt $count failed"
  ((count++))
  sleep 2
done

if [ $count -gt $MAX_RETRY ]; then
  msg="🚨 Server DOWN after $MAX_RETRY attempts!"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

log "Script completed""
CHAT_ID="6339177636"
LOG_FILE="$HOME/logs/monitor.log"

CPU_THRESHOLD=70
DISK_THRESHOLD=80
MAX_RETRY=3

# ===== LOG FUNCTION =====
log() {
  echo "$(date) - $1" >> "$LOG_FILE"
}

log "Script started"

# ===== CPU CHECK =====
cpu=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')
cpu_int=${cpu%.*}

if [ "$cpu_int" -gt "$CPU_THRESHOLD" ]; then
  msg="⚠️ High CPU Usage: $cpu_int%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== DISK CHECK =====
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$disk" -gt "$DISK_THRESHOLD" ]; then
  msg="⚠️ High Disk Usage: $disk%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== SERVER CHECK =====
count=1

while [ $count -le $MAX_RETRY ]
do
  ping -c 1 google.com > /dev/null

  if [ $? -eq 0 ]; then
    log "Server reachable on attempt $count"
    break
  fi

  log "Attempt $count failed"
  ((count++))
  sleep 2
done

if [ $count -gt $MAX_RETRY ]; then
  msg="🚨 Server DOWN after $MAX_RETRY attempts!"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

log "Script completed""
CHAT_ID="6339177636"
LOG_FILE="$HOME/logs/monitor.log"

CPU_THRESHOLD=70
DISK_THRESHOLD=80
MAX_RETRY=3

# ===== LOG FUNCTION =====
log() {
  echo "$(date) - $1" >> "$LOG_FILE"
}

log "Script started"

# ===== CPU CHECK =====
cpu=$(top -bn1 | grep "Cpu" | awk '{print 100 - $8}')
cpu_int=${cpu%.*}

if [ "$cpu_int" -gt "$CPU_THRESHOLD" ]; then
  msg="⚠️ High CPU Usage: $cpu_int%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== DISK CHECK =====
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$disk" -gt "$DISK_THRESHOLD" ]; then
  msg="⚠️ High Disk Usage: $disk%"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

# ===== SERVER CHECK =====
count=1

while [ $count -le $MAX_RETRY ]
do
  ping -c 1 google.com > /dev/null

  if [ $? -eq 0 ]; then
    log "Server reachable on attempt $count"
    break
  fi

  log "Attempt $count failed"
  ((count++))
  sleep 2
done

if [ $count -gt $MAX_RETRY ]; then
  msg="🚨 Server DOWN after $MAX_RETRY attempts!"
  echo "$msg"
  log "$msg"

  curl -s -X POST "https://api.telegram.org/bot$TOKEN/sendMessage" \
  -d chat_id=$CHAT_ID \
  -d text="$msg"
fi

log "Script completed"
