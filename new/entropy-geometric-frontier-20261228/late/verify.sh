#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tests=$(mktemp -d "${TMPDIR:-/tmp}/late.XXXXXXXX")
trap 'rm -rf -- "$tests"' EXIT
sha256sum atlas/Atlas.html *.json width/*.csv width/*.json > "$tests/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$tests/data";fi
bash ../reuse/verify.sh > "$tests/base.log"
tail -1 "$tests/base.log"
for task in unread/verify width/choice joint parity;do
  python3 -I "$task.py" | diff -u "$task.log" -
  echo "$task passed"
done
python3 -I width/verify.py --chart | diff -u width/verify.log -
echo 'Angles, blocks, width and lag tests passed'
bash native/verify.sh "$@"
python3 -I site.py
if [[ "${1:-}" == --full ]]; then
  : "${WORKDIR:?set WORKDIR to native scratch}" "${MATHLIB:?set MATHLIB to prepared Mathlib checkout}"
  bash lean/replay.sh | diff -u lean/lean.log -
  echo 'Lean suffix bounds checked'
  while read -r ref digest;do
    git show "$ref" | sha256sum | grep -q "^$digest "
  done <pins.txt
  echo 'All historical source digests matched'
  bash peers.sh |diff -u peers.log -
  peer=111b5cc6b48eb9d3782605259b228936d288c0ac:new/joint-acquisition-frontier
  git show "$peer/qubit-decision-check.mjs" >"$tests/qubit.mjs"
  git show "$peer/qubit-decision-checks.json" >"$tests/q.json"
  node "$tests/qubit.mjs" |diff -u "$tests/q.json" -
  echo 'Peer delayed, extremal, dimension and weighted checks passed'
  python3 -I figures.py
  python3 -I site.py
  python3 -I browser.py |diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$tests/data"
echo 'Report 35 checks passed'
