#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full|--math);;*)exit 2;;esac
t=$(mktemp -d "${TMPDIR:-/tmp}/signal49.XXXXXXXX")
trap 'rm -rf -- "$t"' EXIT
sha256sum *.json *.obl >"$t/data"
if [[ "${1:-}" != --math ]];then sha256sum atlas/Atlas.html >>"$t/data";fi
if [[ "${1:-}" == --full ]];then sha256sum atlas/*.svg atlas/Plates.pdf Report.pdf >>"$t/data";fi
if [[ "${1:-}" != --compact ]];then
   bash ../floor48/verify.sh >"$t/previous"
   tail -1 "$t/previous"
fi
extra=()
if [[ "${1:-}" == --full || "${1:-}" == --math ]];then
   bash sources.sh|diff -u pins.txt -
   while read -r ref digest;do git show "$ref"|sha256sum|grep -q "^$digest ";done <pins.txt
   git show b672bc98:new/entropy-geometric-frontier-20261228/marked/packet.csv|cmp - ../marked/packet.csv
   git show 1aa2273b:new/joint-acquisition-frontier/charged-redraw-check.js >"$t/peer.js"
   node "$t/peer.js"|diff -u redraw.log -
   for src in THEORY OPEN;do git -C "${V6:?set V6 to local obelisk-v6 repository}" show "5ef91bb9c3c6b99046c3fd0d788605ac82b76e89:$src.md" >"$t/$src";done
   (cd "$t";sha256sum -c -) <v6.sha256
   bash lean/replay.sh |diff -u lean/lean.log -
   echo 'Verified pins, 21 Lean statements and inherited dependencies'
   extra=(--full)
fi
for n in grid same antipode antitrace orbit general copies live experiment native panels;do python3 -IB "$n.py"|diff -u "$n.log" -;done
python3 -IB judge.py "${extra[@]}" |diff -u judge.log -
if [[ "${1:-}" == --full ]];then python3 -IB figures.py;fi
if [[ "${1:-}" != --math ]];then python3 -IB site.py;fi
if [[ "${1:-}" == --full ]];then
   python3 -IB browser.py|diff -u browser.log -
   python3 -B render.py
fi
sha256sum -c "$t/data"
echo "Report 49 checks passed ${1:-offline}"
