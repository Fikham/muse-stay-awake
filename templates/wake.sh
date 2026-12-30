#!/usr/bin/env bash
# Supervisor stay-awake: cek heartbeat bridge Telegram.
# Diam saat sehat; tandai down bila heartbeat basi >= 600 detik.
# Hook watchdog menjalankan ini tiap 300 detik; agent hanya dibangunkan
# pada transisi down/pulih. Token tidak pernah ada di script ini.
set -uo pipefail
BASE="$HOME/workspace/telegram-bridge"
STATE="$BASE/stay-awake/state.json"
HB="$BASE/queue/heartbeat.json"
LOG="$BASE/stay-awake/wake.log"
mkdir -p "$(dirname "$STATE")"
now=$(date +%s); last=0
if [[ -s "$HB" ]]; then
  last=$(jq -r '.ts // .beat_at // 0' "$HB" 2>/dev/null || echo 0)
fi
age=$((now - last)); status="healthy"
if (( age >= 600 )); then
  status="down"
  echo "$(date -Is) heartbeat basi ${age}s, tandai down" >> "$LOG"
fi
jq -cn --arg s "$status" --argjson age "$age" --argjson ts "$now" \
  '{status:$s, heartbeat_age_secs:$age, checked_at:$ts}' > "$STATE.tmp" \
  && mv "$STATE.tmp" "$STATE"
echo "$status age=${age}s"
