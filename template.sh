#! /bin/bash

[[ $1 == "t" ]] && IF="EXAMPLE" || IF="PUZZLE"

cards=()

while read line; do
    cards+=$(echo $line)
done < "$IF"
