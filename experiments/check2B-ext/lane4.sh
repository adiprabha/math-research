while ! grep -q ALL run16.log; do sleep 3; done
export N=15
for c in $(ls chunks/15_* | sort -r); do b=$(basename $c); [ -e res/$b.tsv ] || [ -e res/$b.tmp ] || { s=$(date +%s); nice -n 10 ./check3 -one -red < $c > res/$b.tmpB && mv res/$b.tmpB res/$b.tsv; echo "$b $(($(date +%s)-s))s $(tail -1 res/$b.tsv) $(date +%T) (lane B)" >> run15b.log; }; done
echo "ALL DONE $(date +%T)" >> run15b.log
