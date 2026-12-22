#!/bin/bash
# director's continuation of the Lean build (cache host now allowed)
B=/tmp/claude-0/s/469761105518/scratchpad/vailaya
D=/tmp/claude-0/s/469761105518/scratchpad/vailaya_build
export HOME=$B/home MATHLIB_CACHE_DIR=$B/cache XDG_CACHE_HOME=$B/cache GIT_CONFIG_GLOBAL=/root/.gitconfig
export PATH=$B/lean/bin:$PATH
step(){ echo "=== $(date -u +%FT%TZ) $*"; }
cd $B/build || exit 9
step start; lean --version; git -C $B/dl/repo rev-parse HEAD
lake exe cache get; rc=$?; step "cache get rc=$rc"; [ $rc -eq 0 ] || exit 4
ls -la .lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean || { step "no Mathlib.olean; refusing to compile Mathlib"; exit 5; }
lake build ProperCircularArc; rc=$?; step "lake build ProperCircularArc rc=$rc"; [ $rc -eq 0 ] || exit 6
step "axiom audit (repo's Verification.lean)"
lake env lean Verification.lean > $D/verification.out 2>&1; step "Verification.lean rc=$?"
sort $D/verification.out | uniq -c | sort -rn | head -20
step "final theorem (comparator/Solution.lean + director's #print axioms)"
cp comparator/Solution.lean $D/SolutionAudit.lean
printf '\n#print axioms Comparator.pca_epositive\n#check @Comparator.pca_epositive\n' >> $D/SolutionAudit.lean
lake env lean $D/SolutionAudit.lean > $D/solution.out 2>&1; step "SolutionAudit rc=$?"; cat $D/solution.out
step "challenge file (statement with sorry) elaborates"
lake env lean comparator/Challenge.lean > $D/challenge.out 2>&1; step "Challenge rc=$?"; head -20 $D/challenge.out
step done
