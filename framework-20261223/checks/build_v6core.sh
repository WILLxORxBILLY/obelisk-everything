#!/bin/bash
# Builds the existing Obelisk core (2-core-and-proofs/20261222-repo-obelisk-v6/core) from a copy
# outside the repo with its declared toolchain, Lean 4.36.0 (Lean core only, no Mathlib),
# then checks ExistingBridge.lean against it. Usage: build_v6core.sh WORK
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$HERE/../.." && pwd)"; WORK="$1"
mkdir -p "$WORK" && cd "$WORK"
if [ ! -x lean-4.36.0-linux/bin/lean ]; then
  curl -fL -o l436.tar.zst https://github.com/leanprover/lean4/releases/download/v4.36.0/lean-4.36.0-linux.tar.zst
  if command -v zstd >/dev/null; then zstd -dq l436.tar.zst -o l436.tar
  else python3 -c "import zstandard" 2>/dev/null || pip install -q zstandard
       python3 -c "import zstandard; zstandard.ZstdDecompressor().copy_stream(open('l436.tar.zst','rb'), open('l436.tar','wb'))"; fi
  tar xf l436.tar && rm l436.tar l436.tar.zst
fi
export PATH="$WORK/lean-4.36.0-linux/bin:$PATH"
rm -rf v6core && mkdir v6core && cp -r "$REPO/2-core-and-proofs/20261222-repo-obelisk-v6/core" v6core/
cd v6core/core
# the core builds into the folder above it; build in place instead (the only change)
sed -i 's#^buildDir = "../.lake/build"#buildDir = ".lake/build"#' lakefile.toml
lake build                       # about 25 minutes; every guard file pins statements and axioms
cp "$HERE/ExistingBridge.lean" . && lake env lean ExistingBridge.lean
