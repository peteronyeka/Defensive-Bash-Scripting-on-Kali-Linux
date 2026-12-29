#!/bin/bash
# Lab 4, Script 5 (my fixed version)
# Reads the directory from the DIRECTORY_PATH environment variable and validates it.
# Examples:
#   ./script5_fixed.sh                               -> error: not set
#   DIRECTORY_PATH="$HOME/Desktop" ./script5_fixed.sh -> lists the Desktop
#   DIRECTORY_PATH=/nothere ./script5_fixed.sh        -> error: not a directory

# Read the directory path from the DIRECTORY_PATH environment variable
dir="$DIRECTORY_PATH"

# Guard 1: it must be set (not empty)
if [ -z "$dir" ]; then
    echo "Error: The DIRECTORY_PATH environment variable is not set."
    exit 1
fi

# Guard 2: it must be a real directory
if [ ! -d "$dir" ]; then
    echo "Error: $dir is not a directory."
    exit 1
fi

# List files in the specified directory
echo "Listing files in $dir:"
ls "$dir"
