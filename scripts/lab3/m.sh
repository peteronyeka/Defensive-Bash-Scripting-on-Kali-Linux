#!/bin/bash
# Lab 3: local versus global variables
# Both a and b are local to the function, so after the call they keep their
# original values (23 and 87). With "local a=7889; b=1234" (note the semicolon),
# b would be global and change to 1234.

function1()
{
    local a=7889 b=1234; echo "local a=$a, b changed to $b"
}

a=23
b=87
echo a=$a and b=$b
echo lets call the function now
function1
echo after the function call a is again $a and b is $b
