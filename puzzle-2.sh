#! /bin/bash

IF="input/puzzle-2.txt"

# 2.1
rotation=1
gear_prev=0 # for this case just the first gear
gain_total=0
gain_prev=0
gain_curr=1
swap=""

while read line; do
    gear_lower=$(echo $line | cut -d, -f1)
    gear_upper=$(echo $line | cut -d, -f2)
    #transmission=$(awk  -M -v PREC=100 -v a=$gear_prev -v b=$gear_lower 'BEGIN{printf("%.18f\n", a/b)}')
    gain_curr=$( echo "scale=60; $gear_prev / $gear_lower" | bc -l)

    #factor=$( echo "scale=60; $gear_upper / $gear_lower" | bc -l )
    # find the least gain
    if (( $(echo "$gain_prev != 0" | bc -l) )); then
        gain_tmp=$(echo "$gain_prev * $gain_curr" | bc -l)
        if (( $(echo "$gain_total < $gain_tmp" | bc -l) )); then
            gain_total=$gain_tmp
            swap="$gear_lower,$gear_upper"
        fi
    fi
    # skip the first gear
    if [[ $gear_prev != 0 ]]; then
        rotation=$( echo "scale=60; $rotation * $gain_curr" | bc -l)
    fi
    gear_prev=$gear_upper
    gain_prev=$gain_curr
done < $IF

echo "$rotation, swap: $swap"
