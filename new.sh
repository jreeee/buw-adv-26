#! /bin/bash

puzzles=7

for i in $(seq 1 $puzzles); do
    if ! [[ -f "puzzle-$i.sh" ]]; then
        echo "setting up the thing for day $i"
        cp "template.sh" "puzzle-$i.sh"
        sed -i "s,PUZZLE,input/puzzle-$i.txt," "puzzle-$i.sh"
        sed -i "s,EXAMPLE,input/test-$i.txt," "puzzle-$i.sh"
        read -r -p "copy the values from THE PUZZLE https://advent.bauhaus.social/year/2026/day/$i"
        nano input/test-$i.txt
        read -r -p "copy the values from YOU INPUT https://advent.bauhaus.social/year/2026/day/$i/input"
        nano input/puzzle-$i.txt
        echo "all set, merry puzzling!"
        break
    fi
done
