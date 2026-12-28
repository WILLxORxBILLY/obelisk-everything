#!/bin/bash
# Rebuilds the bridge file from the untouched collection file and checks it.
# Needs: a Mathlib v4.15.0 checkout (run `lake exe cache get` once) and Lean 4.15.0 on PATH.
# Usage: build_obl_bridge.sh /path/to/mathlib4-v4.15.0
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
SRC="$REPO/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean"
ML="$1"
OUT="$ML/OblBridge.lean"
# Edit 1: replace `import UnifiedDots` by `import Mathlib` (for Rat), and add the one name used from
# UnifiedDots, `ObeliskUnified.Covers`, copied verbatim (UnifiedDots.lean lines 266-268).
sed 's/^import UnifiedDots/import Mathlib/' "$SRC" | awk '
  /^set_option autoImplicit false/ && !done {
    print; print "";
    print "namespace ObeliskUnified";
    print "def Covers {X Y Z : Type} (r : X → Y) (q : X → Z) : Prop :=";
    print "  ∀ x y, r x = r y → q x = q y";
    print "end ObeliskUnified"; done=1; next }
  { print }' | grep -v '^#print' > "$OUT"
cat "$HERE/OblBridge.lean" >> "$OUT"
cd "$ML" && lake env lean OblBridge.lean
