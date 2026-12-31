#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/capture.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
trap 'rm -rf -- "$build"' EXIT
for m in Budget Capture; do
  src="$here/$m.lean"
  if [[ "$m" == Budget ]]; then src="$here/../../receipt/lean/Budget.lean"; fi
  cp "$src" .
  sha256sum "$m.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
python3 -I "$here/cycle.py" | diff -u "$here/cycle.log" -
echo "Two-use signed-cycle witness passed"
