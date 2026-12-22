#!/bin/bash
# whole-attempt build; own driver script
B=/tmp/claude-0/s/469761105518/scratchpad/vailaya
export HOME=$B/home MATHLIB_CACHE_DIR=$B/cache XDG_CACHE_HOME=$B/cache
export GIT_CONFIG_GLOBAL=/root/.gitconfig
step(){ echo "=== $(date -u +%FT%TZ) $*"; }
step start
cd $B/lean
curl -fsSL -o lean.tar.zst https://github.com/leanprover/lean4/releases/download/v4.34.0/lean-4.34.0-linux.tar.zst || { step "toolchain download failed"; exit 1; }
sha256sum lean.tar.zst
$B/venv/bin/python -I -c 'import zstandard,sys; zstandard.ZstdDecompressor().copy_stream(open("lean.tar.zst","rb"),sys.stdout.buffer)' | tar -xf - --strip-components=1 || exit 2
export PATH=$B/lean/bin:$PATH
step toolchain; lean --version; lake --version
cp -r $B/dl/repo/. $B/build/
cd $B/build
mkdir -p .lake/packages/mathlib
git -C .lake/packages/mathlib init -q
git -C .lake/packages/mathlib remote add origin https://github.com/leanprover-community/mathlib4
git -C .lake/packages/mathlib fetch -q --depth 1 origin 5ed2965256430c3649e86755f9576b54eca72435 && git -C .lake/packages/mathlib checkout -q FETCH_HEAD || { step "mathlib fetch failed"; exit 3; }
step mathlib-source
lake exe cache get; rc=$?
step "cache get rc=$rc"
[ $rc -eq 0 ] || exit 4
ls .lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean || { step "no Mathlib.olean, refusing to compile Mathlib"; exit 5; }
lake build ProperCircularArc; rc=$?
step "lake build rc=$rc"
exit $rc
