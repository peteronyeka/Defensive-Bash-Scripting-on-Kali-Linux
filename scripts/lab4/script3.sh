#!/bin/bash
# Lab 4, Script 3: check user-entered IP addresses against a blocklist
# Weakness found in testing: entering the same IP twice produces duplicate alerts.

# Ask the user for IP addresses, separated by spaces, stored in an array
read -p "Enter a list of IP addresses to analyze (separated by spaces): " -a user_ips

# Known suspicious IP addresses
suspicious_ips=("192.168.1.100" "10.0.0.2" "172.16.0.5")

# Flag: has any suspicious IP been found?
suspicious_detected=false

# Compare every entered IP with every blocklisted IP
for user_ip in "${user_ips[@]}"; do
    for suspicious_ip in "${suspicious_ips[@]}"; do
        if [[ "$user_ip" == "$suspicious_ip" ]]; then
            echo "Suspicious IP address detected: $user_ip"
            suspicious_detected=true
        fi
    done
done

# Report when nothing was found
if [[ "$suspicious_detected" == "false" ]]; then
    echo "No suspicious IP addresses detected"
fi
