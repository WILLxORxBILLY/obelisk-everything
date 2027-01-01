#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/complement46.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json *.obl transport/*.json transport/*.obl source/three.json >"$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >>"$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >>"$t/data";fi
if [[ "${1:-}" != --compact ]];then
   bash ../margins/verify.sh >"$t/previous"
   tail -1 "$t/previous"
fi
extra=()
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show 2927c299:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
   python3 -I source/pins.py|diff -u source/pins.log -
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins, 46 Lean statements and inherited dependencies'
   extra=(--full)
fi
bash transport/verify.sh "${extra[@]}"
python3 -I source/three.py|diff -u source/three.json -
for n in contacts grid stock readings joins;do python3 -I "$n.py"|diff -u "$n.log" -;done
python3 -I judge.py "${extra[@]}" |diff -u judge.log -
if [[ "${1:-}" == --full ]];then python3 -I figures.py;fi
if [[ "${1:-}" != --math ]];then python3 -I site.py;fi
if [[ "${1:-}" == --full ]];then
   python3 -I browser.py|diff -u browser.log -
   python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 46 checks passed ${1:-offline}"
