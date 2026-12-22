#!/bin/bash
# Fetches/builds the tools pinned in comparator/versions.env (the steps of verify.sh, except that
# the Lean toolchains come from github release assets, because releases.lean-lang.org was blocked,
# and rust is installed under $C instead of ~/.local).
X=$(cd "$(dirname "$0")" && pwd); . "$X/env.sh"; source $VB/build/comparator/versions.env; mkdir -p $C/dl; cd $C/dl
cp -a $VB/build $C/proj          # private copy of the built repository (commit 9c0f9ab)
f(){ git init -q $1 && git -C $1 fetch -q --depth 1 https://github.com/$2 $3 && git -C $1 checkout -q FETCH_HEAD; }
f comparator leanprover/comparator $COMPARATOR_REF
f lean4export leanprover/lean4export $LEAN4EXPORT_REF
f nanoda_lib ammkrn/nanoda_lib $NANODA_REF
curl -fsSL -o landrun https://github.com/Zouuup/landrun/releases/download/$LANDRUN_VERSION/landrun-linux-amd64; chmod +x landrun
curl -fsSL -o rust.tar.gz https://static.rust-lang.org/dist/rust-$RUST_VERSION-x86_64-unknown-linux-gnu.tar.gz
printf '%s  landrun\n%s  rust.tar.gz\n' $LANDRUN_SHA256 $RUST_SHA256 | sha256sum -c || exit 1
tar xzf rust.tar.gz && ./rust-$RUST_VERSION-x86_64-unknown-linux-gnu/install.sh --prefix=$C/rust --without=rust-docs
(cd nanoda_lib && PATH=$C/rust/bin:$PATH cargo build --release --locked)
# Lean 4.32.0-rc1: the toolchain pinned by the comparator repository itself
curl -fsSL -o lean432.tar.zst https://github.com/leanprover/lean4/releases/download/v4.32.0-rc1/lean-4.32.0-rc1-linux.tar.zst
python3 -m venv $C/venv && $C/venv/bin/pip install -q zstandard     # no zstd binary available
$C/venv/bin/python -I -c "import zstandard; zstandard.ZstdDecompressor().copy_stream(open('lean432.tar.zst','rb'), open('lean432.tar','wb'))"
mkdir -p lean432 && tar xf lean432.tar -C lean432 --strip-components=1
(cd comparator && PATH=$C/dl/lean432/bin:$PATH lake build)
(cd lean4export && PATH=$VB/lean/bin:$PATH lake build)
cp "$X/landrun-wrapper" $C/; chmod +x $C/landrun-wrapper
(cd $C/proj/comparator && PATH=$VB/lean/bin:$PATH lake build Challenge Solution)
