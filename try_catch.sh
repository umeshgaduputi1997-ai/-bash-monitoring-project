#!/bin/bash

LOG_FILE="$HOME/logs/error.log"

try() {
  "$@" 2>/dev/null
}

catch() {
  echo "❌ Error in: $1"
  echo "❌ Error in: $1" >> "$LOG_FILE"
}

# ===== MAIN =====
try mkdir test

if [ $? -ne 0 ]; then
  catch "mkdir test"
else
  echo "✅ Folder created"
fi
