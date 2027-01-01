#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "$work/gate.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
python3 -I "$here/panel.py" "$here/../inputs/simultaneous-axis-replay.json" |diff -u <(sed -n "/^def layouts : List Layout/,/⟩\]$/p" "$here/Gate.lean") -
cd "$build"
cp "$here/Gate.lean" .
sha256sum Gate.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Gate.olean Gate.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Gate.olean Gate.lean >Gate.log || { cat Gate.log; exit 1; }
if grep -q 'sorryAx' Gate.log; then echo 'Unexpected admitted theorem'; exit 1; fi
test "$(grep -c '^theorem ' Gate.lean)" = "$(grep -c '^#print axioms ' Gate.lean)"
cat Gate.log
echo 'exit 0'
