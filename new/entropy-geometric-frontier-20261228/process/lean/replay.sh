#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(cd "${WORKDIR:-${TMPDIR:-/tmp}}" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "$work/process.XXXXXXXX")
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$here/../../marked/lean/Bridge.lean" "$here/Paths.lean" "$here/Cells.lean" "$here/Process.lean" .
sha256sum Bridge.lean Paths.lean Cells.lean Process.lean
for m in Bridge Paths Cells Process; do
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean" >"$m.log" || { cat "$m.log"; exit 1; }
  if grep -q 'sorryAx' "$m.log"; then echo 'Unexpected admitted theorem'; exit 1; fi
  if [[ $m != Bridge ]]; then
    test "$(grep -c '^theorem ' "$m.lean")" = "$(grep -c '^#print axioms ' "$m.lean")"
    cat "$m.log"
  fi
done
echo 'exit 0'
