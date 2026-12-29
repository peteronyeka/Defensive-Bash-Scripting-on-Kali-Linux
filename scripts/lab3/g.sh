#!/bin/bash
# Lab 3: sourcing a function, then overriding it
# The second definition with the same name replaces the first one.
# (The same trick can hijack commands through a tampered ~/.bashrc.)

source "$(dirname "$0")/f.sh"   # load f.sh from the same folder as this script
ourfirstfunction

ourfirstfunction()
{
    echo now this is a different one, no?
}

echo "lets call it again!"
ourfirstfunction
echo "what happened to the one we sourced already?"
