#!/bin/bash
# Lab 3: while loop countdown from 5 to 0

echo ------- it is a countdown!
i=5
while (( i < 10 && i >= 0 ))
do
    echo $i
    i=$(( $i - 1 ))
    sleep 0.5
done
