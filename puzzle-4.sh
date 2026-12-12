#! /bin/bash

IF="input/test-4.txt"

X=()
Y=()
Z=()
TYPE=()


while read line; do
	X+=( $( echo "$line" | cut -d' ' -f1 ) )
    Y+=( $( echo "$line" | cut -d' ' -f2 ) )
    Z+=( $( echo "$line" | cut -d' ' -f3 ) )
    if [[ ${X[-1]} -gt 0 ]]; then
        [[ ${Y[-1]} -gt 0 ]] && TYPE+=(0) || TYPE+=(3)
    else
        [[ ${Y[-1]} -gt 0 ]] && TYPE+=(1) || TYPE+=(2)
    fi
done <"$IF"

visited=()
curr_type=0
height=0
length=0

prev_point=( 0 0 0 )



for i in "${!TYPE[@]}"; do
    tmp_idx=0
    tmp_height=4000
    for j in "${!TYPE[@]}"; do
        [[ ${visited[*]} =~ "$j" ]] && continue
        if [[ $curr_type == ${TYPE[j]} ]] && [[ $tmp_height -gt ${Z[j]} ]]; then
            tmp_idx=$j
            tmp_height=${Z[j]}
        fi
    done
    echo "$i, $tmp_idx"
    curr_point=( ${X[tmp_idx]} ${Y[tmp_idx]} ${Z[tmp_idx]} )
    #if [[ ${prev_point[2]} != 0 ]]; then
    tmp_length=$( echo "sqrt((${curr_point[0]} - ${prev_point[0]})^2 + (${curr_point[1]} - ${prev_point[1]})^2 + (${curr_point[2]} - ${prev_point[2]})^2)" | bc -l )
    echo "$(echo $tmp_length | cut -d. -f1)"
    length=$(( $(echo $tmp_length | cut -d. -f1) + length + 1 ))
    #fi
    visited+=($tmp_idx)
    #echo "${curr_point[@]} , ${prev_point[@]}"
    
    curr_type=$(( (curr_type+1)%4 ))
    #echo "type $curr_type"
    prev_point=( ${curr_point[@]} )
done

echo $length
echo "${visited[@]}"