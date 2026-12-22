#!/bin/bash
# usage: bash run.sh WORKDIR   (about 3 minutes; needs g++ and nauty; graph lists go to WORKDIR)
H=$(cd "$(dirname "$0")" && pwd); W=$1; mkdir -p "$W"; cd "$W"
python3 $H/witness.py > $H/witness.out
for p in extend filter states3 forward; do g++ -O2 -std=c++17 -o $p $H/$p.cpp; done
{ echo '@' > c1.g6
for n in $(seq 2 12); do ./extend < c$((n-1)).g6 | nauty-shortg -q > c$n.g6; echo "class graphs on $n vertices (extension): $(wc -l < c$n.g6)"; done
for n in $(seq 4 9); do echo "class graphs on $n vertices (nauty-geng + filter): $(nauty-geng -q $n | ./filter)"; done; } > $H/generate.out
{ for n in 9 10 11 12; do echo "n=$n"; ./states3 < c$n.g6; done
echo "positive control: the 13-vertex witness graph"; echo 'Lz[wwKB?[@oFoF' | ./states3; } > $H/states3.out
for n in 3 4 5 6 7 8 9 10; do echo "n=$n"; ./forward < c$n.g6; done > $H/forward.out
