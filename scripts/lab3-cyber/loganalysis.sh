#!/bin/bash
# Lab 3, cyber exercise 1: brute-force detection in auth.log (improved version)
# Shows SSH events from one suspicious IP, then counts its failed password attempts.
# Run with: sudo ./loganalysis.sh   (auth.log is readable only by root and the adm group)

LOG_FILE="/var/log/auth.log"
SUSPICIOUS_IP="192.168.220.132"

grep "$SUSPICIOUS_IP" "$LOG_FILE" | grep "sshd" | awk '{print $1, $3, $4, $5, $6, $7, $8}'
echo "Failed logins from $SUSPICIOUS_IP: $(grep "$SUSPICIOUS_IP" "$LOG_FILE" | grep -c "Failed password")"
