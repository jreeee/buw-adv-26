#! /bin/bash

knots=( )
start=( )

top=0

# all arrays
for i in $(ls "output/3/"); do
    start+=($i)
    tmp=( )
    # create array per file
    while read line; do
        tmp+=($line)
    done <"output/3/$i"
    # sort
    readarray -t sorted < <(printf '%s\n' "${tmp[@]}" | sort -n)
    echo "${sorted[@]}"
    missing=0
    # iterate from lowest to highest, check for missing values
    for j in $(seq "${sorted[0]}" "${sorted[-1]}" ); do

        if ! [[ ${sorted[*]} =~ "$j" ]]; then
            (( missing++ ))
        fi
    done
    knots+=($missing)
done

# cant be bothered to write a check lol
for i in "${!knots[@]}"; do
    echo "knots: ${knots[i]} - num: ${start[i]}"
done