#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "$work/cuts.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Cuts.lean" .
sha256sum Cuts.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Cuts.olean Cuts.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Cuts.olean Cuts.lean >Cuts.log || { cat Cuts.log; exit 1; }
if grep -q 'sorryAx' Cuts.log; then echo 'Unexpected admitted theorem'; exit 1; fi
test "$(grep -c '^theorem ' Cuts.lean)" = "$(grep -c '^#print axioms ' Cuts.lean)"
cat Cuts.log
echo 'exit 0'
