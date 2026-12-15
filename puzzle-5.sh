#! /bin/bash

[[ $1 == "t" ]] && IF="input/test-5.txt" || IF="input/puzzle-5.txt"

cards=()

while read line; do
    pre=${line:0:1}
    post=${line:1}
    case $pre in
    "D" )
        pre=1;;
    "C" )
        pre=2;;
    "H" )
        pre=3;;
    "S" )
        pre=4;;
    esac
    case $post in
    "J" )
        post=2001;;
    "Q" )
        post=2002;;
    "K" )
        post=2003;;
    "A" )
        post=2004;;
    * )
    # zero pad for alignment
        post=$(printf %04d $post)
    esac
    cards+=( "$pre$post" )
    
done < "$IF"

start=10001 # start at D1
end=42005
steps=0
idx=$(( ${#cards[@]} - 1 ))

tmp=$end

# snailing along, back to front

while [[ $tmp -ge $start ]]; do
    a=$(echo ${tmp:1:4})
    [[ $a == 0000 ]] && tmp=$(( tmp - 7996 )) && continue
    swapped=0
    for j in "${!cards[@]}"; do
        #jj=$(( i+1+j ))
        if [[ $tmp -gt $j ]] && [[ ${cards[j]} -gt ${cards[idx]} ]] && [[ $tmp == ${cards[j]} ]]; then
            card_swp=${cards[idx]}
            #cards=( card_swp "${cards[@]}" )
            cards[idx]=${cards[j]}
            cards[j]=$card_swp
            swapped=1
            (( idx-- ))
            break
        fi
    done
    (( tmp-- ))
    (( steps += swapped))
    [[ $(( tmp%100 )) == 0 ]] && echo "at $tmp, swaps $steps"
    #echo "run $i"
    #echo ${cards[@]}
done

echo "took $steps steps" 