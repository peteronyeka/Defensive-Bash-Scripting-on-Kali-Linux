#!/bin/bash
# Lab 4, Script 5 (lab version, kept to show the flaw)
# Flaw: the comments describe a check on the DIRECTORY_PATH environment variable,
# but the code never reads it. dir is set on the line above the check, so the
# check can never be true: it is dead code. See script5_fixed.sh.

# Set the environmental variable for the directory path
dir="/home/kali/Desktop"

# Check if the DIRECTORY_PATH environmental variable is set
if [ -z "$dir" ]; then
    echo "Error: The DIRECTORY_PATH environmental variable is not set."
    exit 1
fi

# List files in the specified directory
echo "Listing files in $dir:"
ls "$dir"
