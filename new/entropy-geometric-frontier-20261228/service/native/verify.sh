#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I service.py|diff -u service.log -
python3 -I meters.py | diff -u meters.log -
case "${1:-}" in
    --compact|'') ;;
    --full) python3 -I execute.py "$WORKDIR/verified"|diff -u execute.log - ;;
    *) exit 2 ;;
esac
echo "Eight-origin witness and temporal meter checks passed $*"
