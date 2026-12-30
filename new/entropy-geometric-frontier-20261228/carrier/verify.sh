#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/carrier.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum *.json atlas/*.json > "$tests/data"
for task in geometry capacity waiting path; do
  python3 -I "$task.py" | diff -u "$task.log" -
done
python3 -I words.py
python3 -I site.py
sha256sum -c "$tests/data"
if [[ "${1:-}" = --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared checkout}"
  bash replay.sh | diff -u lean.log -
  python3 -I capacity.py --git | diff -u capacity.log -
  python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
  git show c675c0adaeb22f5d374cffd6f8806888fa2f260c:algorithm-20261223/checks/obl_eval2.py > "$tests/other.py"
  echo "4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0  $tests/other.py" | sha256sum -c -
  python3 -I "$tests/other.py" . | diff -u independent.log -
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py | diff -u browser.log -
  python3 -B render.py
  sha256sum -c "$tests/data"
fi
echo 'Carrier checks passed'
