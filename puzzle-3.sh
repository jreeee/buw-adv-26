#! /bin/bash

IF="input/puzzle-3.txt"

declare -a l1
declare -a l2

result=0

i=0
while read line; do
	l1t=$(echo $line | cut -d'>' -f1)
    l2t=$(echo $line | cut -d'>' -f2)
    l1[$i]=$l1t
    l2[$i]=$l2t
    (( i++ ))
done <"$IF"

declare -a idxs

# start, idx, steps
_iterate () {
    # echo "$1 $2 $3, ${l2[$2]}" > /dev/tty
    idxs+=( $2 )
    steps=$3
    if [[ $1 == "${l2[$2]}" ]]; then
        result=$steps
        return 0
    fi
    for i in "${!l1[@]}"; do
        # echo "l1 ${l1[$i]}: l2 ${l2[$2]}" > /dev/tty
        if [[ "${l2[$2]}" == "${l1[$i]}" ]]; then
            # done+=( $i )
            (( steps++ ))
            #echo "gaming $i + $steps" > /dev/tty
            echo $i >> output/3/$1
            _iterate "$1" "$i" "$steps"
        fi
    done
}

lengths=( )
curr=0
val=0

for i in "${!l1[@]}"; do
    if ! [[ ${idxs[*]} =~ "$i" ]]; then
        line=$i
        echo "line $line"
        echo $i > output/3/$i
        _iterate "${l1[$i]}" "$i" "1"
        res=$result
        echo "result $res"
        #echo "${idxs[@]}"
        lengths+=( $res )
        if [[ $res -gt $curr ]]; then
            echo "$res, $curr, $line"
            curr=$res
            val=${l1[$line]}
        fi
    fi
done

echo "start $val"