#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/spin.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
trap 'rm -rf -- "$build"' EXIT
pin=531d20f7fb660a8cfdeba99df274367bb9621eba:obl-20261223/checks/ManyQuestions.lean
git -C "$here" show "$pin" >ManyQuestions.lean
echo '628de4b4096621e3ac8f104c01caebc2fa37822a9c7ccd32805a03b3a983584a  ManyQuestions.lean' | sha256sum --check --status
cp "$here/Geometry.lean" "$here/Bridge.lean" "$here/Ancilla.lean" .
for m in ManyQuestions Geometry Bridge Ancilla; do
  sha256sum "$m.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean" >"$m.log"
  if grep -q 'sorryAx' "$m.log"; then echo 'Unexpected admitted theorem'; exit 1; fi
  cat "$m.log"
  echo 'exit 0'
done
