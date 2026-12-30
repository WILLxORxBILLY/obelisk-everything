#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
archive=$(cd "$here/../../../3-studies/gravity-and-charge/earlier/gravity-complexity" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/fork.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
for m in Cover ThreePorts Early Walk Radius Projection Bridge; do
  cp "$archive/$m.lean" .
  sha256sum "$m.lean"
  echo "lean -o $m.olean $m.lean"
  lean -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
for file in ../formal/Sharp Dual ChartCost PacketSpectrum Packet294 PacketConnection Carrier Tilt ShellFlags Buckets ReturnRead Flags Audit; do
  m=${file##*/}
  cp "$here/$file.lean" .
  sha256sum "$m.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
