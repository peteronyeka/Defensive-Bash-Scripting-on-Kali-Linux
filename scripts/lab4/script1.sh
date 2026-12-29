#!/bin/bash
# Lab 4, Script 1: count failed login attempts in sample log data
# Result with this data: Total failed login attempts: 4
# To count successful logins instead, change the pattern AND the label to match.

# Sample log data
log_data="Failed login attempt from 192.168.1.100
Failed login attempt from 10.0.0.2
Successful login from 192.168.1.101
Failed login attempt from 192.168.1.100
Failed login attempt from 192.168.1.100"

# Counter for failed login attempts
failed_attempts=0

# Loop through the log data one line at a time
while read -r line; do
    if [[ $line == *"Failed login attempt"* ]]; then
        ((failed_attempts++))
    fi
done <<< "$log_data"

# Display the total
echo "Total failed login attempts: $failed_attempts"
