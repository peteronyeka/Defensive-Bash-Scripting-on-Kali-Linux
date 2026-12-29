#!/bin/bash
# Lab 3, cyber exercise 3: my improved file monitor, watching /etc
# - inotifywait -m keeps watching (no re-arm gap), so no events are missed
# - every alert names the event and file and is logged with a timestamp
# - the log file is root-only
# Run with: sudo ./intrusion2.sh
# Do not set WATCH_DIR to /var/log: the script would detect its own log writes forever.

WATCH_DIR="/etc"
LOG_FILE="/var/log/intrusion.log"

touch "$LOG_FILE"
chmod 600 "$LOG_FILE"

log_intrusion() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

echo "Monitoring $WATCH_DIR ... press Ctrl+C to stop"

inotifywait -m -r -q -e modify,create,delete,move "$WATCH_DIR" |
while read -r path event file; do
    alert="$event on ${path}${file}"
    echo "ALERT: $alert"
    log_intrusion "$alert"
done
