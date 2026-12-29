#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/fluctuation.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Fluctuation.lean" .
sha256sum Fluctuation.lean
echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false Fluctuation.lean"
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false Fluctuation.lean
echo 'exit 0'
