#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
LEAN_HOME=${LEAN_HOME:-"$ROOT/../07-formal/toolchain/lean-4.34.0-darwin_aarch64"}
EXPECTED_LEAN_SHA=1b370cfcbf44e80d1b004ab1b1ab9a4c73951f9f7c242140bcff9bc577576554
EXPECTED_MATHLIB=5ed2965256430c3649e86755f9576b54eca72435

[ -x "$LEAN_HOME/bin/lean" ] || { echo "missing Lean at $LEAN_HOME (set LEAN_HOME)" >&2; exit 2; }
printf '%s  %s\n' "$EXPECTED_LEAN_SHA" "$LEAN_HOME/bin/lean" | shasum -a 256 -c -
actual=$(git -C "$ROOT/mathlib4" rev-parse HEAD)
[ "$actual" = "$EXPECTED_MATHLIB" ] || { echo "mathlib hash mismatch: $actual" >&2; exit 3; }
export PATH="$LEAN_HOME/bin:$PATH"
"$LEAN_HOME/bin/lean" --version
cd "$ROOT/mathlib4"
lake env lean "$ROOT/Certificate.lean"
