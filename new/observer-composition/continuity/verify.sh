#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
test -x "$B"
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path;do
 printf '%s  %s\n' "$sha" "$file"|sha256sum --quiet -c -
 if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$commit:$path"|cmp - "$file";fi
done <pins.tsv
echo 'Pinned inputs verified.'
(
 for f in seed-enlistment-replay selected-square-duality-replay coherent-contact-cover mixed-contact-concurrency;do
  node peer/$f.js | cmp - peer/$f.json
 done
) &
replay=$!
snap=$(sha256sum screen.json line.json bridge.json dual.json shift.json phase/phase.json native/{receipt,results}.json)
lean -j2 -DwarningAsError=true Resident.lean|tee "$d/lean"
test "$(grep -c "^'Resident[.]" "$d/lean")" = 13
if grep -Eq 'sorryAx|_native|implemented_by' "$d/lean";then exit 1;fi
python3 -B screen.py
python3 -B line.py
python3 -B bridge.py
python3 -B charge.py
python3 -B shift.py
lean -j2 -DwarningAsError=true Orbit.lean|tee "$d/orbit"
test "$(grep -c "^.Live[.]" "$d/orbit")" = 5
if grep -Eq "sorryAx|_native|implemented_by" "$d/orbit";then exit 1;fi
for dir in phase native tape;do bash "$dir"/verify.sh;done
sha256sum -c --quiet <<< "$snap"
wait "$replay"
echo 'Four upstream replays agree byte for byte.'
python3 -B render.py
