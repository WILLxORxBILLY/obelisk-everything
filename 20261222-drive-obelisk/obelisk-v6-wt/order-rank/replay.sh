#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -f "$work"/{space,curve,matching,sight,borrow,gram}.log "$work"/{privacy.py,borrow.py,privacy.html}; rmdir "$work"' EXIT
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
for check in space curve matching sight borrow gram; do
    python3 -B "$check.py" > "$work/$check.log"
    diff -u "$check.log" "$work/$check.log"
    echo "PASS $check"
done
cp privacy.py borrow.py "$work/"
python3 -B "$work/privacy.py"
cmp privacy.html "$work/privacy.html"
echo "PASS privacy"

