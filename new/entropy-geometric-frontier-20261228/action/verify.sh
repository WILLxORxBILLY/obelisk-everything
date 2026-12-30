#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/action.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum *.json origin/*.json > "$tests/data"
for task in equilibrium dynamics physical strict autonomous; do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
bash origin/verify.sh
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  bash lean/replay.sh | diff -u lean/lean.log -
  bash lean/pulse.sh | diff -u lean/pulse.log -
  echo 'Lean response and pulse theorems passed'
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
echo 'Action checks passed'
