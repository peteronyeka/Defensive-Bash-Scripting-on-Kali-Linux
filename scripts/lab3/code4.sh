#!/bin/bash
# Lab 3: user-account audit - list usernames and stop when "kali" is found

cat /etc/passwd | cut -d: -f 1 >fff
echo -------
for user in $(cat $HOME/fff)
do
    echo $user
    if [ "$user" = "kali" ]
    then
        echo kali user found!
        break
    fi
done
