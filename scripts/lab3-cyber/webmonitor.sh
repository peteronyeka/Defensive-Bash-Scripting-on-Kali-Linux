#!/bin/bash
# Lab 3, cyber exercise 3: web-server monitor (lab version)
# Weaknesses found in testing: missed the index.html defacement in a rapid attack,
# and its log records neither the event nor the file affected.
# Run with: sudo ./webmonitor.sh

ALERT_ME="/var/www/html"
log_intrusion() {
echo "Intrusion detected in $ALERT_ME at $(date): $1" >> /var/log/intrusion.log
}
while true; do
inotifywait -r -e modify,create,delete,move "$ALERT_ME"
log_intrusion "Suspicious file activity detected"
done
