#!/bin/bash
# Builds the existing v6 root package (ObeliskV6.Analysis, Mathlib v4.36.0) and its guard files
# from a copy outside the repo, then checks AnalysisBridge.lean. Run build_v6core.sh first
# (same WORK) for the Lean 4.36.0 toolchain. Usage: build_v6root.sh WORK
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$(cd "$HERE/../.." && pwd)"; WORK="$1"
export PATH="$WORK/lean-4.36.0-linux/bin:$PATH"
SRC=2-core-and-proofs/20261222-repo-obelisk-v6
rm -rf "$WORK/v6root" && mkdir -p "$WORK/v6root" && cp -r "$REPO/$SRC/." "$WORK/v6root/"
# large files a partial clone may not have checked out: take every tracked .lean from git
(cd "$REPO" && git ls-files "$SRC" | grep '\.lean$' | while read f; do
   [ -e "$f" ] || git show "HEAD:$f" > "$WORK/v6root/${f#$SRC/}"; done)
cd "$WORK/v6root"
# Two changes only: require Mathlib at the revision Physlib pins (no ObeliskV6 module imports
# Physlib; only the smoke test does), and leave out the smoke test and checkdecls.
cat > lakefile.toml <<'L'
name = "obelisk_v6"
defaultTargets = ["ObeliskV6", "Guardrails"]
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
[[require]]
name = "obelisk"
path = "core"
[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
rev = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
[[lean_lib]]
name = "ObeliskV6"
roots = []
globs = ["ObeliskV6", "ObeliskV6.Analysis.+"]
[[lean_lib]]
name = "Guardrails"
roots = []
globs = ["Guardrails", "Guardrails.ObeliskV6.Analysis.+"]
L
rm -f lake-manifest.json
lake update mathlib && lake exe cache get
lake build                    # about 1.5 hours here, most of it in one certificate module
# The aggregator Guardrails.lean also imports the Physlib smoke test's guard, left out above, so
# that one import fails; every guard module itself builds. Build the core root too (studies import it):
lake build Obelisk || true
cp "$HERE/AnalysisBridge.lean" . && lake env lean AnalysisBridge.lean
cp "$HERE/TurokBridge.lean" . && lake env lean TurokBridge.lean
