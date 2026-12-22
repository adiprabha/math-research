# usage: run_nanoda.sh <out-prefix> <module> <"quoted","decls"> <export decls...>
n=$1; m=$2; pp=$3; shift 3
[ -s $n.export ] || $L4E $m -- "$@" > $n.export; echo "export rc=$?"; ls -la $n.export; head -1 $n.export
bash nanoda_config.sh $PWD/$n.export "$pp" > $n.json
( time $NANODA $n.json ) > $W/logs/nanoda-$n.log 2>&1; echo "nanoda rc=$?" | tee -a $W/logs/nanoda-$n.log
