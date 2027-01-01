#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full);;*)exit 2;;esac
hashes=$(sha256sum Margins.obl panels.json stock.json wires.json receipts.json)
python3 -I build.py|diff -u build.log -
if [[ "${1:-}" == --full ]];then
    bash pin.sh|diff -u pins.txt -
    python3 -I execute.py --full |diff -u execute.log -
else
    python3 -I execute.py |diff -u execute.log -
fi
sha256sum -c - <<<"$hashes"
echo "All four panels, actual turns, relative sign, inverse and 207 judgments verified"
