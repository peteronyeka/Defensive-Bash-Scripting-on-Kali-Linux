#!/bin/bash
# Lab 4, Script 6: debugging with set -x
# Each command is printed (with a leading +) before it runs, with variables filled in.
# The failing ls shows the script carries on after an error, and that $( ) captures
# only normal output: the error goes to stderr, so result stays empty.
# Never leave set -x on in a script that handles passwords: it prints variable values.

set -x  # Enable debugging mode (prints each command before executing)

echo "Starting the script"

variable="Hello,  World!"
echo "$variable"   # quoted, so the double space is kept

# This command will cause an error because the folder does not exist
result=$(ls /nonexistentfolder)

echo "End of the script"
