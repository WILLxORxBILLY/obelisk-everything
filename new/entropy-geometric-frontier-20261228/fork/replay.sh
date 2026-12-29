#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/fork.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
for file in Dual ChartCost PacketSpectrum Packet294 Carrier ShellFlags; do
  cp "$here/$file.lean" .
  file=${file##*/}
  sha256sum "$file.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $file.olean $file.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$file.olean" "$file.lean"
  echo 'exit 0'
done
