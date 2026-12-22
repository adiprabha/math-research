while ! grep -q real pca14.log; do sleep 5; done
while ! grep -q real F15.log; do sleep 5; done
for n in 13 14; do nice -n 10 ./pcacmp pca14/pca_$n.g6 < F$n.g6; done > pcacmp.log 2>&1
./run.sh 15 F15.g6 1 -one -red
