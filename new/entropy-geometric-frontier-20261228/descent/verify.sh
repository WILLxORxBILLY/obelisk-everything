#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/descent.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum *.json atlas/*.json > "$tests/data"
for task in levels peers period precision refresh; do
  python3 -I "$task.py" | diff -u "$task.log" -
done
python3 -I words.py
python3 -I site.py
sha256sum -c "$tests/data"
if [[ "${1:-}" = --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared checkout}"
  bash replay.sh | diff -u lean.log -
  python3 -I peers.py --git | diff -u peers.log -
  python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
  git show 20cfac6943d7abb2aae1c2fff642cd7a3c4e78e3:algorithm-20261223/checks/obl_eval2.py > "$tests/other.py"
  echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tests/other.py" | sha256sum -c -
  python3 -I "$tests/other.py" . | diff -u independent.log -
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py | diff -u browser.log -
  python3 -B render.py
  sha256sum -c "$tests/data"
fi
echo 'Descent checks passed'
