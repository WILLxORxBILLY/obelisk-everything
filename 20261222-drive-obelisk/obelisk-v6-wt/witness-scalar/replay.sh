#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
  bash check.sh "$@"
  python3 -B cycle.py
  python3 -B verify.py
  python3 -B threshold.py
} | tee "$work/replay.txt"
diff -u checks.txt "$work/replay.txt"
echo "Replay matches checks.txt."
