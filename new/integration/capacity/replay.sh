#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
: "${B:?Set B to the absolute path of the pinned obelisk-lang executable from replay.sh}"
test -x "$B"
export B
lean --version | grep -F 'version 4.36.0'
python3 --version
python3 -B capacity/sources.py | diff -u logs/capacity-sources.txt -
echo 'source receipts matched'
work=$(mktemp -d)
pin=e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b
git show "$pin:new/report-parity/before/Orbit.lean" > "$work/Orbit.lean"
cp Kernel.lean capacity/Reverse.lean "$work/"
(
  cd "$work"
  export LEAN_PATH="$work"
  if grep -nE '^[[:space:]]*(private |protected )?axiom |\b(sorry|admit|native_decide)\b' *.lean; then exit 1; fi
  for module in Orbit Kernel Reverse; do
    sha256sum "$module.lean"
    lean -j2 -DwarningAsError=true -o "$module.olean" "$module.lean"
  done
)
python3 -B -c "from native import replay,Path; replay(Path('capacity/Delay.obl')); replay(Path('Matrix.obl'))"
python3 -B capacity/check.py
echo 'all checks passed'
