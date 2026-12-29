#!/bin/bash
# Lab 3: defining a function
# Running ./f.sh defines the function in a child process, so it disappears afterwards.
# Use "source f.sh" to load it into the current shell, then run: ourfirstfunction

ourfirstfunction()
{
    echo "this is our first function, it displays the date and the system's uptime!"
    date
    uptime
}
