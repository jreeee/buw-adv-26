#! /bin/bash

IF="input/test-1.txt"

# 1.1
x=0
y=0

coords=()
coords+=("$x x $y")
coord_steps=()
coord_steps+=(0)

skipped=0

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
    curr_coords="$x x $y"
    echo "${coords[@]}"
    echo $steps
    for i in "${!coords[@]}"; do
        if [[ $curr_coords == ${coords[$i]} ]]; then
            # if [[ $(( i + 1 )) == ${#coords[@]} ]]; then
            #     continue
            # fi
            echo "match"
            steps_total=${coord_steps[-1]}
            steps_i=${coord_steps[$i]}
            saved=$((steps_total-steps_i))
            echo $saved
            (( skipped+=( steps_total-steps_i) ))
        fi
    done
    coords+=("$curr_coords")
    steps_old=${coord_steps[-1]}
    coord_steps+=( $(( steps+steps_old )) )


done <"$IF"

res=$(( x*y ))
echo "x: $x, y: $y, result $res, steps saved: $skipped"