#!/bin/bash
# One-time setup of everything the checks need, in a work folder OUTSIDE the repo.
# Usage: tools/setup.sh [WORK]   (default WORK=$HOME/obelisk-check-tools)
# Installs: Lean 4.15.0, a Mathlib v4.15.0 checkout with its prebuilt cache, and obelisk-lang
# built from the collection's source against the stand-in obelisk-core in tools/obelisk-core-standin.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
WORK="${1:-$HOME/obelisk-check-tools}"
mkdir -p "$WORK" && cd "$WORK"

# 1. Lean 4.15.0
if [ ! -x lean-4.15.0-linux/bin/lean ]; then
  curl -fL -o lean.tar.zst https://github.com/leanprover/lean4/releases/download/v4.15.0/lean-4.15.0-linux.tar.zst
  if command -v zstd >/dev/null; then zstd -dq lean.tar.zst -o lean.tar
  else python3 -c "import zstandard" 2>/dev/null || pip install -q zstandard
       python3 -c "import zstandard; zstandard.ZstdDecompressor().copy_stream(open('lean.tar.zst','rb'), open('lean.tar','wb'))"; fi
  tar xf lean.tar && rm lean.tar lean.tar.zst
fi
export PATH="$WORK/lean-4.15.0-linux/bin:$PATH"

# 2. Mathlib v4.15.0 with its prebuilt cache (about 5 GB)
if [ ! -d mathlib ]; then
  git clone --depth 1 --branch v4.15.0 https://github.com/leanprover-community/mathlib4.git mathlib
  (cd mathlib && lake exe cache get)
fi

# 3. obelisk-lang from the collection's Rust source, against the stand-in obelisk-core
#    (the real crate, obelisk-v8/rust/crates/obelisk-core, is not in the collection)
rm -rf oblbuild && mkdir oblbuild
cp -r "$REPO/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust" oblbuild/
cp -r "$HERE/obelisk-core-standin" oblbuild/obelisk-core
sed -i 's#path = "../../../obelisk-v8/rust/crates/obelisk-core"#path = "../obelisk-core"#' oblbuild/rust/Cargo.toml
(cd oblbuild/rust && cargo build --release)
# 4. Source text for the quote check: the overnight recovery zips (stored in the repo as parts) and
#    the Foundations PDF as text. Parts are read with `git show`, so this also works in a partial clone.
mkdir -p "$WORK/extras/z"
for pair in "m:5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip.parts" \
            "a1:5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip.parts" \
            "a3:5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip.parts"; do
  name="${pair%%:*}"; dir="${pair#*:}"
  if [ ! -d "$WORK/extras/z/$name" ]; then
    : > "$WORK/extras/z/$name.zip"
    for part in $(git -C "$REPO" ls-tree --name-only HEAD "$dir/" | grep '/part-' | sort); do
      git -C "$REPO" show "HEAD:$part" >> "$WORK/extras/z/$name.zip"
    done
    want=$(git -C "$REPO" show "HEAD:$dir/SHA256" | awk '{print $1}')
    got=$(sha256sum "$WORK/extras/z/$name.zip" | awk '{print $1}')
    [ "$want" = "$got" ] || { echo "checksum mismatch for $name"; exit 1; }
    mkdir -p "$WORK/extras/z/$name" && (cd "$WORK/extras/z/$name" && unzip -q -o "../$name.zip" '*.md' '*.txt')
    rm "$WORK/extras/z/$name.zip"
  fi
done
pdftotext -layout "$REPO/3-studies/exchange-and-witnesses/wave-function-01a288f9/synthesis-final/output/pdf/Obelisk-Foundations.pdf" "$WORK/extras/wf.txt"
echo "Setup done in $WORK"
