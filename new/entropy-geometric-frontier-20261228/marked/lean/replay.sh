#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/bridge.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Bridge.lean" .
sha256sum Bridge.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Bridge.olean Bridge.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Bridge.olean Bridge.lean >Bridge.log || { cat Bridge.log; exit 1; }
cat Bridge.log
if grep -q 'sorryAx' Bridge.log; then echo 'Unexpected admitted theorem'; exit 1; fi
sha256sum "$here/panel.py" | sed "s@  .*/panel.py@  panel.py@"
python3 "$here/panel.py"
echo 'exit 0'
