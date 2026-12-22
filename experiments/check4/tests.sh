#!/bin/bash
# Compile Fidelity.lean and Bridge.lean against the built Solution, then export them and
# re-check them (whole transitive closure) with nanoda.
. /tmp/claude-0/s/469761105518/scratchpad/h/check4/env.sh
export PATH=$VB/lean/bin:$C/dl/lean4export/.lake/build/bin:$PATH
X=/home/user/math-research/experiments/check4; mkdir -p $C/t/out
cd $C/proj/comparator
LP=$(lake env printenv LEAN_PATH)
run(){ m=$1; shift
  lake env lean --root=$X -o $C/t/out/$m.olean $X/$m.lean; echo "lean $m rc=$?"
  LEAN_PATH=$LP:$C/t/out lean4export $m -- "$@" > $C/$m.export; echo "lean4export $m rc=$? bytes=$(stat -c%s $C/$m.export)"
  bash $X/nanoda_config.sh $C/$m.export > $C/$m.json
  $C/dl/nanoda_lib/target/release/nanoda_bin $C/$m.json 2>&1 | grep -v '^$' | tail -1; echo "nanoda $m rc=${PIPESTATUS[0]}"; }
run Fidelity Check4.pca_epositive_manuscript Check4.manuscriptPCA_iff Check4.pca_empty Check4.pca_K1 \
  Check4.pca_E2 Check4.pca_K2 Check4.pca_K3 Check4.pca_K2K1 Check4.pca_C4 Check4.pca_C5 \
  Check4.pca_C4twin "Check4.claw_not_pca'"
run Bridge Check4.coeffs_nonneg
