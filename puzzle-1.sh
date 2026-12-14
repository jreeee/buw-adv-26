#! /bin/bash

IF="input/puzzle-1.txt"

# 1.1
x=0
y=0

coord_pos_x_at=(0)
coord_pos_y_at=(0)

while read line; do
	# update x / y
    steps=$(echo $line | cut -d* -f1)
    dir=$(echo $line | cut -d* -f2)
    x_upd=0
    y_upd=0
    case $dir in
    ">" )
        (( x+=steps ))
        x_upd=1
        ;;
    "<" )
        (( x-=steps ))
        x_upd=-1
        ;;
    "^" )
        (( y-=steps ))
        y_upd=1
        ;;
    "v" )
        (( y+=steps ))
        y_upd=-1
        ;;
    esac
    
    
    for _ in $(seq 1 $steps); do
        coord_pos_x_at+=( $(( ${coord_pos_x_at[-1]} + upd_x )) )
        coord_pos_y_at+=( $(( ${coord_pos_y_at[-1]} + upd_y )) )
    done
    
    steps_old=${total_steps_at[-1]}
    total_steps_at+=( $(( steps+steps_old )) )

done <"$IF"

res=$(( x*y ))
echo "x: $x, y: $y, result: $res all steps ${total_steps_at[-1]}, steps saved: $skipped"

steps=0
skip_from=()
skip_to=()

for i in "${!coord_pos_x_at[@]}"; do

    for j in "${!coord_pos_x_at[@]}-1-$i"; do
        [[ ${coord_pos_x_at[i]} != ${coord_pos_x_at[j+i+1]} ]] && continue
        [[ ${coord_pos_y_at[i]} != ${coord_pos_y_at[j+i+1]} ]] && continue
        ! [[ ${skip_from[*]} =~ "$i" ]] && skip_from+=($i) skip_to+=(  $(( j+i+1 )) )
    done
done

echo "${skip_from[@]}" "--" "${skip_to[@]}"