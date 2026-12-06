#! /bin/bash

IF="input/puzzle-2.txt"

# 2.1
rotation=1
gear_prev=10 # for this case just the first gear

while read line; do
    gear_lower=$(echo $line | cut -d, -f1)
    gear_upper=$(echo $line | cut -d, -f2)
    #transmission=$(awk  -M -v PREC=100 -v a=$gear_prev -v b=$gear_lower 'BEGIN{printf("%.18f\n", a/b)}')
    transmission=$( echo "scale=60; $gear_prev / $gear_lower" | bc -l)
    echo "transmission: $transmission"
    factor=$( echo "$gear_upper / $gear_lower" | bc -l )
    echo "gear: $factor"
    gear_prev=$gear_upper
    #rotation=$(awk  -M -v PREC=100 -v a=$rotation -v b=$transmission 'BEGIN{printf("%.18f\n", a*b)}')
    rotation=$( echo "scale=60; $rotation * $transmission" | bc -l)
done < $IF

echo $rotation

# 222263.999999999999999999999999999999999999999999999999999982872331 -> 222264 is not it, neither 222260 idfk