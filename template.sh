#! /bin/bash

[[ $1 == "t" ]] && IF="EXAMPLE" || IF="PUZZLE"


while read line; do
    a=$(echo $line | cut -d, -f1)
    b=$(echo $line | cut -d, -f2)
done < "$IF"
