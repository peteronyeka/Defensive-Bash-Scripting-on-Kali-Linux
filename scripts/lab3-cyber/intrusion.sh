#!/bin/bash
# Lab 3, cyber exercise 3: basic file monitor (lab version)
# Weakness found in testing: inotifywait exits after each event and re-arms,
# so events in that gap are missed (for example MOVED_TO when a file is renamed).
# Requires: inotify-tools.  Run with: sudo ./intrusion.sh

ALERT_ME="/etc"
while true; do
inotifywait -r -e modify,create,delete,move "$ALERT_ME"
echo "Suspicious file activity detected in $ALERT_ME"
done
