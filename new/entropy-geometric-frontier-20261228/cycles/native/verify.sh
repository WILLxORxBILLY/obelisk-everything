#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full);;*)exit 2;;esac
python3 -I build.py|diff -u build.log -
if [[ "${1:-}" == --full ]];then
    bash pin.sh|diff -u pins.txt -
    python3 -I execute.py --full |diff -u execute.log -
else
    python3 -I execute.py |diff -u execute.log -
fi
echo "All 96 shortest reversals, charges, policies and 646 native judgments verified ${1:-offline}"
