#!/bin/bash
# Lab 4, Script 7: stop at the first error with set -e
# The script exits at the failing ls, and its exit status is ls's own code (2).
# Check with: ./script7.sh; echo $?
# Limits: set -e does not stop on failures inside if tests, after ||, or in the
# middle of a pipe (add "set -o pipefail" for pipes).

set -e  # Exit immediately if any command returns a non-zero status

echo "Starting the script"

variable="Hello, World!"
echo $variable

ls /nonexistentfolder  # This will cause the script to exit

echo "End of the script"  # This won't be executed if the above line fails
