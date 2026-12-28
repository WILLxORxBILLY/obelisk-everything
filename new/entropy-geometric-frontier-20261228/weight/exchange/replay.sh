#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
source_dir=$(cd "$here/../../../../3-studies/gravity-and-charge/earlier/gravity-complexity" && pwd)
cd "${MATHLIB:?set MATHLIB to the prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/exchange.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
cp "$source_dir/Cover.lean" "$source_dir/ThreePorts.lean" "$here/Exchange.lean" .
for m in Cover ThreePorts Exchange; do
  args=()
  if [[ "$m" == Exchange ]]; then
    args=(-DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false)
  fi
  sha256sum "$m.lean"
  echo lean "${args[@]}" -o "$m.olean" "$m.lean"
  lean "${args[@]}" -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
