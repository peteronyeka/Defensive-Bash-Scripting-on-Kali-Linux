#!/bin/bash
# Lab 3: wildcard matching - does the string contain "Linux" anywhere?

VAR='GNU/Linux is an operating system'

if [[ $VAR == *"Linux"* ]]; then
    echo "It's there."
fi
