#!/bin/sh
# Task-local bootstrap: no elan/global profile modifications.
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
LEAN_HOME=${LEAN_HOME:-"$ROOT/toolchain/lean-4.34.0-darwin_aarch64"}
LEAN_SHA=1b370cfcbf44e80d1b004ab1b1ab9a4c73951f9f7c242140bcff9bc577576554
MATHLIB_REV=5ed2965256430c3649e86755f9576b54eca72435

if [ ! -x "$LEAN_HOME/bin/lean" ]; then
  command -v zstd >/dev/null 2>&1 || { echo "zstd is required for bootstrap" >&2; exit 2; }
  mkdir -p "$ROOT/toolchain"
  archive="$ROOT/toolchain/lean-4.34.0-darwin_aarch64.tar.zst"
  curl --fail --location --retry 3 \
    https://github.com/leanprover/lean4/releases/download/v4.34.0/lean-4.34.0-darwin_aarch64.tar.zst \
    --output "$archive"
  tar --use-compress-program=unzstd -xf "$archive" -C "$ROOT/toolchain"
fi
printf '%s  %s\n' "$LEAN_SHA" "$LEAN_HOME/bin/lean" | shasum -a 256 -c -
export LEAN_HOME
export PATH="$LEAN_HOME/bin:$PATH"

if [ ! -d "$ROOT/mathlib4/.git" ]; then
  git clone https://github.com/leanprover-community/mathlib4.git "$ROOT/mathlib4"
fi
git -C "$ROOT/mathlib4" checkout --detach "$MATHLIB_REV"
cd "$ROOT/mathlib4"
# Hydrate package repositories, then restore and enforce the release manifest pins.
lake update
git checkout -- lake-manifest.json
python3 "$ROOT/pin_dependencies.py" "$ROOT/mathlib4/lake-manifest.json" "$ROOT/mathlib4/.lake/packages"
lake exe cache get
lake build Mathlib
exec "$ROOT/verify.sh"
