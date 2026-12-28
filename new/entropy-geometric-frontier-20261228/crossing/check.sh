#!/usr/bin/env bash
# Run from any directory with MATHLIB pointing to a prepared v4.36.0 checkout.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
packet=$(cd "$here/../../../3-studies/gravity-and-charge/earlier/gravity-complexity" && pwd)
cd "${MATHLIB:?point MATHLIB at the Mathlib v4.36.0 checkout}"
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/packet.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
for m in Cover ThreePorts Early Walk Radius Projection Bridge; do cp "$packet/$m.lean" .; done
cp "$here/Crossing.lean" .
for m in Cover ThreePorts Early Walk Radius Projection Bridge Crossing; do
    sha256sum "$m.lean"
    echo "lean -o $m.olean $m.lean"
    lean -o "$m.olean" "$m.lean"
done
echo "All eight modules exited 0"
