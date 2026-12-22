#!/bin/sh
cd /tmp/claude-0/s/469761105518/scratchpad/cex
while kill -0 10796 2>/dev/null; do sleep 5; done
C=$(ps -o pid= --ppid 10729); kill 10729 $C
run(){ ./anneal $1 $2 $3 $4 ann/n$1_$2_s$4$5.txt $5; }
run 14 7,7 300 11; run 16 8,8 400 12; run 15 5,5,5 250 13; run 18 9,9 400 14; run 12 4,4,4 60 15; run 18 6,6,6 300 16; run 15 8,7 200 17; run 14 5,5,4 150 18; run 16 6,5,5 200 19; run 15 4,4,4,3 300 20 4
