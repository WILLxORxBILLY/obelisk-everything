#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/sync.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum atlas/Atlas.html *.json pair/*.json native/*.json > "$tests/data"
if [[ "${1:-}" == --full ]]; then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$tests/data"; fi
for task in ceiling spin reference pair/replay; do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  bash lean/replay.sh | diff -u lean/lean.log -
  bash lean/replay.sh --review | diff -u lean/review.log -
  echo 'Lean projection, conditional price and ancilla theorems passed'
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
echo 'Report 31 checks passed'
