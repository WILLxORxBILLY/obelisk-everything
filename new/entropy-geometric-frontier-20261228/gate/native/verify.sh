#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I gate.py |diff -u gate.log -
case "$#:$*" in
    0:|1:--compact) ;;
    1:--full) python3 -I execute.py "$WORKDIR/verified" |diff -u execute.log - ;;
    *) exit 2 ;;
esac
echo "Nine-role native files checked $*"
