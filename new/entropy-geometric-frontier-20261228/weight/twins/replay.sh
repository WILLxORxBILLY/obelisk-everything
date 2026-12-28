#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to the prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/twins.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Twins.lean" .
sha256sum Twins.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Twins.olean Twins.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Twins.olean Twins.lean
echo 'exit 0'
