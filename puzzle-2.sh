#! /bin/bash

IF="input/puzzle-2.txt"

# 2.1
rotation=1
gear_prev=0 # for this case just the first gear
ratio=100
swap=""

while read line; do
    gear_lower=$(echo $line | cut -d, -f1)
    gear_upper=$(echo $line | cut -d, -f2)
    #transmission=$(awk  -M -v PREC=100 -v a=$gear_prev -v b=$gear_lower 'BEGIN{printf("%.18f\n", a/b)}')
    gain_curr=$( echo "scale=60; $gear_prev / $gear_lower" | bc -l)
    tmp_ratio=$( echo "scale=60; $gear_upper / $gear_lower" | bc -l )
    # find the least gain
    if (( $(echo "$tmp_ratio < $ratio" | bc -l) )); then
        ratio=$tmp_ratio
        swap="$gear_lower,$gear_upper"
    fi
    # skip the first gear
    if [[ $gear_prev != 0 ]]; then
        rotation=$( echo "scale=60; $rotation * $gain_curr" | bc -l)
    fi
    gear_prev=$gear_upper
done < $IF

echo "$rotation, swap: $swap"
