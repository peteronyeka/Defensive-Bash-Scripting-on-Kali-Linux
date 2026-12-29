#!/bin/bash
# Lab 3: four kinds of for loop

for i in 1 2 3 4 5
do
    echo "The value of variable i is $i"
done
echo ----------

for j in {1..5}
do
    echo "The value of variable j is $j"
done
echo ----------

echo "Bash version ${BASH_VERSION}..."
for k in {0..10..2}
do
    echo "The value of variable k is $k"
done
echo ----------

for (( c=1; c<=5; c++ ))
do
    echo "The value of variable c is $c"
done
