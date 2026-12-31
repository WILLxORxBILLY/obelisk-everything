#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/reuse.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum atlas/Atlas.html *.json > "$tests/data"
if [[ "${1:-}" == --full ]]; then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$tests/data"; fi
for task in angles cycle panel wedge/verify; do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  bash lean/replay.sh | diff -u lean/lean.log -

  echo 'Lean receipt theorems passed'
  while read -r ref digest; do
    git show "$ref" | sha256sum | grep -q "^$digest "
  done < pins.txt
  echo 'Sources agree with pins'
  for trial in 72909559:verify:checks 72909559:reuse-check:reuse-checks 6908bc54:quadratic-check:quadratic-checks 1cb81ff8:certification-check:certification-checks; do
    IFS=: read -r sha task result <<<"$trial"
    path="$(git rev-parse "$sha"):new/joint-acquisition-frontier"
    git show "$path/$task.mjs" > "$tests/$task.mjs"
    git show "$path/$result.json" > "$tests/$result.json"
    node "$tests/$task.mjs" | diff -u "$tests/$result.json" -
    echo "$task replayed against peer transcript"
  done
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py | diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$tests/data"
echo 'Report 34 checks passed'
