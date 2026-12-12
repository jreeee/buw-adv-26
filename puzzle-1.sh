#! /bin/bash

IF="input/puzzle-1.txt"

# 1.1
x=0
y=0

minmax=(0 0 0 0)

coord_pos_x_at=(0)
coord_pos_y_at=(0)
total_steps_at=(0)

skipped=0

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
        [[ $x -gt ${minmax[0]} ]] && minmax[0]=$x
        ;;
    "<" )
        (( x-=steps ))
        x_upd=-1
        [[ $x -lt ${minmax[1]} ]] && minmax[1]=$x
        ;;
    "^" )
        (( y-=steps ))
        y_upd=1
        [[ $y -lt ${minmax[3]} ]] && minmax[3]=$y
        ;;
    "v" )
        (( y+=steps ))
        y_upd=-1
        [[ $y -gt ${minmax[2]} ]] && minmax[2]=$y
        ;;
    esac
    
    # check for overlap
    im_step_x=${coord_pos_x_at[-1]}
    im_step_y=${coord_pos_y_at[-1]}
    for i in "${!steps[@]}"; do
        (( im_step_x += x_upd ))
        (( im_step_y += y_upd ))
        for ((j=0; j<${#total_steps_at[@]}-1; j++)); do
            # check movement dir at that point:
            # along y
            if [[ ${coord_pos_x_at[j]} == ${coord_pos_x_at[j+1]} ]]; then
                # find the bigger y
                [[ ${coord_pos_y_at[j]} -gt ${coord_pos_y_at[j+1]} ]] && big_y=${coord_pos_y_at[j]} small_y=${coord_pos_y_at[j+1]} flip=0 || big_y=${coord_pos_y_at[j+1]} small_y=${coord_pos_y_at[j]} flip=1
                # intersection!
                #echo "${coord_pos_y_at[$j]} - ${coord_pos_y_at[$j+1]} and $big_y , $small_y"
                if [[ $small_y -le $im_step_y ]] && [[ $big_y -ge $im_step_y ]]; then
                    echo "gaming at $im_step_x x $im_step_y"
                fi
                # if [[ $(( i + 1 )) == ${#coords[@]} ]]; then
                #     continue
                # fi
                # echo "match"
                # steps_total=${coord_steps[-1]}
                # steps_i=${coord_steps[$i]}
                # saved=$((steps_total-steps_i))
                # echo $saved
                # (( skipped+=( steps_total-steps_i) ))
            fi
        done
    done

    # update vars
    coord_pos_x_at+=($x)
    coord_pos_y_at+=($y)
    steps_old=${total_steps_at[-1]}
    total_steps_at+=( $(( steps+steps_old )) )
    echo "${minmax[@]}"

done <"$IF"

res=$(( x*y ))
echo "x: $x, y: $y, result: $res all steps ${total_steps_at[-1]}, steps saved: $skipped"

