#!/bin/bash
# Lab 3: inventory - find every file in the home folder that is a bash script

echo ------- lets find bash scripts!
for file in $HOME/*
do
    if [[ $(grep -l -s "#!/bin/bash" $file) = "$file" ]]
    then
        echo $file is a bash script!
    fi
done
