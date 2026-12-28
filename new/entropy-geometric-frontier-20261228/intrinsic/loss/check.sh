#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
src="$here/../../../../3-studies/gravity-and-charge/earlier/gravity-complexity"
cd "${MATHLIB:?absolute path to prepared Mathlib}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
echo "Mathlib $(git rev-parse HEAD)"
lean --version
stage=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/sign-loss.XXXXXXXX")
export LEAN_PATH="$stage:$(lake env printenv LEAN_PATH)"
cd "$stage"
cp "$src/Walk.lean" .
cp "$here/Loss.lean" .
for m in Walk Loss; do
  sha256sum "$m.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
