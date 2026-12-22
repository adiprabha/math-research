#!/bin/bash
# run.sh N FILE PROCS OPTS... : split FILE in chunks, run check3 on each (skips finished chunks), results res/N_*.tsv
N=$1;F=$2;P=$3;shift 3;export OPTS="$*";mkdir -p chunks res;[ -e chunks/${N}_0000 ] || split -d -a 4 -l 20000 $F chunks/${N}_
export N;ls chunks/${N}_* | xargs -P $P -I{} bash -c 'b=$(basename {});[ -e res/$b.tsv ]||{ s=$(date +%s);nice -n 10 ./check3 $OPTS < {} > res/$b.tmp && mv res/$b.tmp res/$b.tsv;echo "$b $(($(date +%s)-s))s $(tail -1 res/$b.tsv) $(date +%T) fails=$(awk -F"\t" "\$1!~/^#/&&\$4>0&&(\$2==31||(\$1!~/^ARC/))" res/$b.tsv|wc -l)";}' >> run$N.log 2>&1
echo "ALL DONE $(date +%T)" >> run$N.log
