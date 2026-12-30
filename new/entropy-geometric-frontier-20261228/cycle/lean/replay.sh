#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
test "$(git rev-parse HEAD)" = fc4f59e577feb1a4956671bc04ac18aaaf8cd842
test "$(cat lean-toolchain)" = leanprover/lean4:v4.36.0
git rev-parse HEAD
lean --version
build=$(mktemp -d "${WORKDIR:-${TMPDIR:-/tmp}}/window.XXXXXXXX")
export LEAN_PATH="$build:$(lake env printenv LEAN_PATH)"
cd "$build"
trap 'rm -rf -- "$build"' EXIT
python3 -I - "$here" <<'PY'
import re,sys
from pathlib import Path
here=Path(sys.argv[1])
s=(here.parent/'winner.txt').read_text()
assert re.fullmatch('[01]{512}\n',s)
code=(here/'Witness.lean').read_text()
packed=re.search(r'def winner .*?\(\((\d+) >>>',code).group(1)
assert int(packed)==int(s.strip()[::-1],2)
print('512 bits match the proof input, earliest at low bit')
PY
for m in Window Witness; do
  cp "$here/$m.lean" .
  sha256sum "$m.lean"
  echo "lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o $m.olean $m.lean"
  lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean"
  echo 'exit 0'
done
