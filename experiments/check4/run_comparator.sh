#!/bin/bash
# pinned comparator run (real landrun sandbox, nanoda + Lean kernel)
. /tmp/claude-0/s/469761105518/scratchpad/h/check4/env.sh
export PATH=/tmp/claude-0/s/469761105518/scratchpad/vailaya/lean/bin:/tmp/claude-0/s/469761105518/scratchpad/h/check4/dl/lean4export/.lake/build/bin:/tmp/claude-0/s/469761105518/scratchpad/h/check4/dl/comparator/.lake/build/bin:$PATH
export COMPARATOR_LANDRUN=/tmp/claude-0/s/469761105518/scratchpad/h/check4/landrun-wrapper COMPARATOR_NANODA=/tmp/claude-0/s/469761105518/scratchpad/h/check4/dl/nanoda_lib/target/release/nanoda_bin
cd /tmp/claude-0/s/469761105518/scratchpad/h/check4/proj/comparator
echo "start $(date -u +%FT%TZ)"; sha256sum Challenge.lean Solution.lean config.json
lake env comparator config.json; rc=$?
echo "comparator exit code: $rc"; echo "end $(date -u +%FT%TZ)"
