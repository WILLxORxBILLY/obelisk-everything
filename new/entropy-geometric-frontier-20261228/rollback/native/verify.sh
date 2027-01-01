#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I build.py | diff -u build.log -
case "${1:-}" in
    ''|--compact) ;;
    --full) python3 -I execute.py | diff -u execute.log - ;;
    *) exit 2 ;;
esac
echo 'Native prefix and packet checks passed' "$@"
