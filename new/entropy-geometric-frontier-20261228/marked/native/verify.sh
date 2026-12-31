#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I emit.py
python3 -I physical.py | diff -u physical.log -
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}"
  tests=$(mktemp -d "${TMPDIR:-/tmp}/resident.XXXXXXXX")
  trap 'rm -rf -- "$tests"' EXIT
  TMPDIR="$tests" python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
  TMPDIR="$tests" python3 -I -B rack_probe.py "$WORKDIR/verified" | diff -u rack.log -
  git show 20cfac6943d7abb2aae1c2fff642cd7a3c4e78e3:algorithm-20261223/checks/obl_eval2.py > "$tests/other.py"
  echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tests/other.py" | sha256sum --status -c -
  python3 -I "$tests/other.py" . | diff -u independent.log -
fi
echo 'Native marked transport checks passed'
