while ! grep -q ALL run14.log; do sleep 5; done
shuf --random-source=<(yes 20261222) -n 5000 F15.g6 | sort > par15.g6
(time nice -n 10 ./gen3 4 S16.g6 < par15.g6) > S16.log 2>&1
./run.sh 16 S16.g6 1 -one -red
