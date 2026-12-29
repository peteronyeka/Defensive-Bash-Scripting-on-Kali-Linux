#!/bin/bash
# Lab 4, Script 2: count failed login attempts from a log file
# Fix applied: the lab version used plain "exit", which reported success (status 0)
# even when the log file was missing. "exit 1" reports the failure correctly.
# Test data: see ../../samples/Security.log (copy it to ~/Desktop/Security.log)

# Path to the log file on the desktop
log_file="$HOME/Desktop/Security.log"

# Stop with an error if the log file does not exist
if [ ! -f "$log_file" ]; then
    echo "Log file not found on the desktop: $log_file"
    exit 1
fi

# Counter for failed login attempts
failed_attempts=0

# Loop through the log file one line at a time
while read -r line; do
    if [[ $line == *"Failed login attempt"* ]]; then
        ((failed_attempts++))
    fi
done < "$log_file"

# Display the total
echo "Total failed login attempts: $failed_attempts"
