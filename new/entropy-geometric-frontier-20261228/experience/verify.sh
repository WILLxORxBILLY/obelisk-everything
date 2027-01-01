#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d "${TMPDIR:-/tmp}/experience38.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json fixtures/*.json fixtures/*.obl native/*.json native/*.obl atlas/Atlas.html >"$t/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
  bash ../process/verify.sh >"$t/base.log"
  tail -1 "$t/base.log"
fi
for n in limits charge axis geometry; do
  python3 -I "$n.py" |diff -u "$n.log" -
  echo "$n replayed"
done
g++ -std=c++20 -O3 -Wall -Wextra -Werror closures.cpp -o "$t/closures"
"$t/closures" 2>"$t/closures.log"|diff -u closures.csv -
diff -u closures.log "$t/closures.log"
if [[ "${1:-}" == --full ]];then
  bash fixtures/verify.sh --full
  bash native/verify.sh --full
  bash lean/replay.sh |diff -u lean/lean.log -
  echo 'Lean cuts replayed'
  git show ff000d232efd:framework-20261223/checks/EllisMeasure.lean >"$t/EllisMeasure.lean"
  (cd "$MATHLIB"; lake env lean "$t/EllisMeasure.lean")|diff -u lean/ellis.log -
  echo 'Ellis Lean source replayed'
  bash sources.sh |diff -u pins.txt -
  while read -r ref digest; do
    git show "$ref" |sha256sum |grep -q "^$digest "
  done <pins.txt
  echo 'All pins matched'
  for n in coherent-contact-cover mixed-contact-concurrency seed-enlistment; do
    ref=32e210f90bcc
    if [[ "$n" == seed-enlistment ]]; then ref=43a6d8337fc0; fi
    obj=$ref:new/joint-acquisition-frontier/$n-replay
    git show "$obj.js" >"$t/$n.js"
    node "$t/$n.js" |diff -u <(git show "$obj.json") -
    echo "$n peer output confirmed"
  done
  for n in ratio_potential_check.py basin_check.py ratio_potential_check.log;do
    git show e4e5eb7b8aae:deep-pass-20261222/tools/$n >"$t/$n"
  done
  python3 -I "$t/ratio_potential_check.py"|diff -u "$t/ratio_potential_check.log" -
  echo 'Comparison ratio matched'
  python3 -I figures.py
else
  bash fixtures/verify.sh
  bash native/verify.sh
fi
python3 -I site.py
if [[ "${1:-}" == --full ]];then
  python3 -I browser.py |diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$t/data"
echo 'Report 38 checks passed'
