#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/prepare.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum *.json support/*.json > "$tests/data"
for task in install design orders decide transfer; do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
bash support/verify.sh
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  bash lean/replay.sh | diff -u lean/lean.log -
  echo 'Lean preparation theorems passed'
  while read -r ref digest; do
    git show "$ref" | sha256sum | grep -q "^$digest "
  done < pins.txt
  echo 'Sources agree with pins'
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py | diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$tests/data"
echo 'Preparation checks passed'
