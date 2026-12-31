#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B optimal.py | diff -u checks.log -
work=$(mktemp -d)
trap 'if test -f "$work/positive"; then rm "$work/positive"; fi; rmdir "$work"' EXIT
rustc -Dwarnings -O positive.rs -o "$work/positive"
"$work/positive" | diff -u positive.log -
echo 'Turn-length certificates, XOR bounds and effective actor-preparation checks passed'
