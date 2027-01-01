#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/fibres43.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json *.obl native/*.json native/*.obl append/*.json >"$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >>"$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >>"$t/data";fi
if [[ "${1:-}" != --compact ]];then
   bash ../centre/verify.sh >"$t/previous"
   tail -1 "$t/previous"
fi
extra=()
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show 347f9d2e:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
   for f in guarded-subset-kernel.cjs guarded-subset-kernel-replay.json;do git show 986a078b:new/joint-acquisition-frontier/"$f" |cmp - "$f";done
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins, 36 Lean statements and inherited dependencies'
   extra=(--full)
fi
node guarded-subset-kernel.cjs|python3 -I -c 'import json,sys;assert json.load(sys.stdin)==json.load(open("guarded-subset-kernel-replay.json"))'
bash append/verify.sh "${extra[@]}"
bash native/verify.sh "${extra[@]}"
for n in slices incidence bill calls score;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I contrast.py "${extra[@]}" |diff -u contrast.log -
python3 -I contrast.py --flag "${extra[@]}" |diff -u flag.log -
python3 -I contrast.py --diameter "${extra[@]}" |diff -u diameter.log -
if [[ "${1:-}" == --full ]];then python3 -I figures.py;fi
if [[ "${1:-}" != --math ]];then python3 -I site.py;fi
if [[ "${1:-}" == --full ]];then
   python3 -I browser.py|diff -u browser.log -
   python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 43 checks passed ${1:-offline}"
