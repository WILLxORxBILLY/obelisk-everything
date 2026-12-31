#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/receipt.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/Receipt.lean" .
sha256sum Receipt.lean
echo 'lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Receipt.olean Receipt.lean'
lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o Receipt.olean Receipt.lean >Receipt.log || { cat Receipt.log; exit 1; }
cat Receipt.log
if grep -q 'sorryAx' Receipt.log; then echo 'Unexpected admitted theorem'; exit 1; fi
echo 'exit 0'
