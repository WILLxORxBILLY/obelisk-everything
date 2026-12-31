#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d "${TMPDIR:-/tmp}/process37.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum atlas/Atlas.html *.json >"$t/data"
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >> "$t/data";fi
if [[ "${1:-}" != --compact ]];then
  bash ../marked/verify.sh >"$t/base.log"
  tail -1 "$t/base.log"
fi
for n in contract process congruence visits stationary;do
  python3 -I "$n.py" |diff -u "$n.log" -
  echo "$n replayed"
done
bash native/verify.sh "$@"
if [[ "${1:-}" == --full ]];then
  : "${MATHLIB:?set MATHLIB to the pinned Mathlib checkout}"
  for dir in height pairlean lean; do
    bash "$dir/replay.sh" |diff -u "$dir/lean.log" -
    echo "Lean $dir replayed"
  done
  while read -r ref digest;do
    git show "$ref" | sha256sum | grep -q "^$digest "
  done <pins.txt
  echo 'All source digests matched'
  joint=63a0d5f3968ccd077832217c1db1f485bd852e5d:new/joint-acquisition-frontier
  git show "$joint/phase-current-check.mjs" >"$t/phase.mjs"
  node "$t/phase.mjs" ../marked/packet.csv |diff -u <(git show "$joint/phase-current-checks.json") -
  echo 'Peer phase current matched'
  git show 4213c766338d5a9e14a47b7abbe84c59995be0d9:framework-20261223/checks/lincoln/dry.py >"$t/dry.py"
  python3 -I "$t/dry.py" |diff -u dry.log -
  echo 'Lincoln dry run matched'
  peer=7febc33c6585239744cf1fcb02591d90b59a2322:deep-pass-20261222/tools
  mkdir "$t/datafiles" "$t/datafiles/data"
  for f in {basin,convergence}_check.{py,log} {enlistment,whole_fibre}_check.py data/convergence_witnesses.json;do
    git show "$peer/$f" >"$t/datafiles/$f"
  done
  cmp convergence_witnesses.json "$t/datafiles/data/convergence_witnesses.json"
  for n in convergence basin; do
    python3 -I "$t/datafiles/${n}_check.py" | diff -u "$t/datafiles/${n}_check.log" -
    echo "Claude $n reproduced"
  done
  python3 -I figures.py
fi
python3 -I site.py
if [[ "${1:-}" == --full ]];then
  python3 -I browser.py |diff -u browser.log -
  python3 -B render.py
fi
sha256sum -c "$t/data"
echo 'Report 37 checks passed'
