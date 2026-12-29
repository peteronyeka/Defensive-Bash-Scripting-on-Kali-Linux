#!/bin/bash
# Lab 3, cyber exercise 3: my improved web-server monitor
# Same design as intrusion2.sh, pointed at the web root.
# Caught all three steps of the rapid attack (web shell upload, defacement, deletion)
# that the lab version partly missed.
# Run with: sudo ./webmonitor2.sh

WATCH_DIR="/var/www/html"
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
