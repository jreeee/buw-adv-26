#! /bin/bash

IF="input/puzzle-3.txt"

declare -a l1
declare -a l2

i=0
while read line; do
	l1t=$(echo $line | cut -d'>' -f1)
    l2t=$(echo $line | cut -d'>' -f2)
    l1[$i]=$l1t
    l2[$i]=$l2t
    (( i++ ))
done <"$IF"

done=( )

# start, idx, steps
_iterate () {
    # echo "$1 $2 $3, ${l2[$2]}" > /dev/tty
    steps=$3
    if [[ $1 == "${l2[$2]}" ]]; then
        echo "$steps"
        return 0
    fi
    for i in "${!l1[@]}"; do
        # echo "l1 ${l1[$i]}: l2 ${l2[$2]}" > /dev/tty
        if [[ "${l2[$2]}" == "${l1[$i]}" ]]; then
            # done+=( $i )
            (( steps++ ))
            #echo "gaming $i + $steps" > /dev/tty
            _iterate "$1" "$i" "$steps"
        fi
    done
}

lengths=( )
curr=0
val=0

for i in "${!l1[@]}"; do
    echo "line $i"
    res=$(_iterate "${l1[$i]}" "$i" "1")
    echo "$res"
    lengths+=( $res )
    if [[ $res -gt $curr ]]; then
        curr=$res
        val=${l1[$i]}
    fi
done

echo "${length[@]}"
echo $val