#! /bin/bash

IF="input/puzzle-1.txt"

# 1.1
x=0
y=0

while read line; do
	# update x / y
    steps=$(echo $line | cut -d* -f1)
    dir=$(echo $line | cut -d* -f2)
    case $dir in
    ">" )
        (( x+=steps ));;
    "<" )
        (( x-=steps ));;
    "^" )
        (( y-=steps ));;
    "v" )
        (( y+=steps ));;
    esac
done <"$IF"

res=$(( x*y ))
echo "x: $x, y: $y, result $res"