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

if [[ $# == 0 ]]; then
    echo "computing 4.1"
    declare -A visited
    curr_type=0
    length=0

    prev_point=( 0 0 0 )

    for i in "${!TYPE[@]}"; do
        tmp_idx=-1
        tmp_height=4500 # fuggin lies
        for j in "${!TYPE[@]}"; do
            [[ ${visited[$j]} ]] && continue
            if [[ $curr_type == ${TYPE[j]} ]] && [[ $tmp_height -gt ${Z[j]} ]]; then
                tmp_idx=$j
                tmp_height=${Z[j]}
            fi
        done
        if (( tmp_idx < 0 )); then
            echo "ERROR: No matching point at iteration $i, type $curr_type"
            break
        fi
        curr_point=( ${X[tmp_idx]} ${Y[tmp_idx]} ${Z[tmp_idx]} )
        if [[ ${prev_point[2]} != 0 ]]; then
            tmp_length=$( echo "sqrt((${curr_point[0]} - ${prev_point[0]})^2 + (${curr_point[1]} - ${prev_point[1]})^2 + (${curr_point[2]} - ${prev_point[2]})^2)" | bc -l )
            tmp_length_ceil=$(echo "$tmp_length" | awk '{n=int($1); print n + ($1 > n)}')
            #echo "length for $i: $tmp_length_ceil"
            length=$(( tmp_length_ceil + length ))
        fi
        visited[$tmp_idx]=1
        
        curr_type=$(( (curr_type+1)%4 ))
        prev_point=( ${curr_point[@]} )
    done

    # 742745
    echo "total length $length"
else
    echo "computing 4.2"

    length=0
    tmp_height=0
    tmp_idx=0
    #topmost point
    for i in "${!TYPE[@]}"; do
        if [[ $tmp_height -lt ${Z[i]} ]]; then
            tmp_idx=$i
            tmp_height=${Z[i]}
        fi
    done
    curr_point=( ${X[$tmp_idx]} ${Y[$tmp_idx]} ${Z[$tmp_idx]} )
    echo "starting at" "${curr_point[@]}"


    for i in "${!TYPE[@]}"; do
        tmp_idx=( -1 -1 -1 -1 )
        tmp_height=( 0 0 0 0)
        for j in "${!TYPE[@]}"; do
            subst=${TYPE[j]}
            if [[ ${tmp_height[subst]} -lt ${Z[j]} ]] && [[ ${Z[j]} -lt ${curr_point[2]} ]]; then
                tmp_idx[subst]=$j
                tmp_height[subst]=${Z[j]}
            fi
        done
        # echo "${tmp_idx[@]}"
        # echo "${tmp_height[@]}"
        found=0
        for j in {0..3}; do
            (( tmp_idx[j] >= 0 )) && found=1
        done

        if (( !found )); then
            echo "total dist $length"
            break
        fi
        dist=5000
        dist_idx=-1
        for j in $(seq 0 3); do
            subst=${tmp_idx[j]}
            (( subst < 0 )) && continue
            tmp_dist=$( echo "sqrt((${curr_point[0]}- ${X[subst]})^2 + (${curr_point[1]} - ${Y[subst]})^2 + (${curr_point[2]} - ${Z[subst]})^2)" | bc -l )
            if (( $( echo "$tmp_dist < $dist" | bc -l ) )); then
                dist=$tmp_dist
                dist_idx=${tmp_idx[j]}
            fi
        done
        [[ $dist_idx == -1 ]] && echo "terminate, length $length"
        dist=$(echo "$dist" | awk '{n=int($1); print n + ($1 > n)}')
        length=$(( length + dist ))
        curr_point=( ${X[dist_idx]} ${Y[dist_idx]} ${Z[dist_idx]} )
        #echo "going to ${curr_point[@]}" 
        # 67150 ^ 67000 ^ 65000?
    done

fi
