#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to the prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/fibres.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Fibres.lean" .
sha256sum Fibres.lean
args=(-DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false)
echo lean "${args[@]}" -o Fibres.olean Fibres.lean
lean "${args[@]}" -o Fibres.olean Fibres.lean
echo 'exit 0'
