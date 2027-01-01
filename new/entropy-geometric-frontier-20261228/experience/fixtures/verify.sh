#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I seed.py | diff -u seed.log -
python3 -I audit.py | diff -u audit.log -
case "$#" in
  0) ;;
  1) [[ "$1" == --full ]]
     python3 -I execute.py "$WORKDIR/verified" | diff -u execute.log - ;;
  *) exit 2 ;;
esac
echo "Role contacts and chronological counts verified $*"
