#!/bin/bash
# Lab 3: comparing two strings
# Change VAR2 to "Leynuxize" to see the "not equal" branch.

VAR1="Linuxize"
VAR2="Linuxize"

if [ "$VAR1" = "$VAR2" ]; then
    echo "Strings are equal."
else
    echo "Strings are not equal."
fi
