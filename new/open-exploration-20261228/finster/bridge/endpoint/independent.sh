#!/bin/sh
# From endpoint. Pass the path to the pinned finster-20261230 directory.
set -eu
src=$(realpath "${1:?source path}")
test -x "$B"
test -n "$LEAN_PATH"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
python3 -B adapt.py "$src" "$work"
for which in eleven thirteen; do
 case "$which" in
 eleven) f="$src/eleven/kernel_all.json"; audit=../../kernel/check.py; localfile=$f ;;
 thirteen) f="$src/thirteen/kernel_7_50.json"; audit=$work/audit.py; localfile=$work/shift.json ;;
 esac
 python3 -B "$audit" "$f"
 (cd ../../cells && sh replay.sh "$localfile")
done
python3 -B roots.py "$src"
python3 -B - "$src" <<'PY'
from pathlib import Path
import sys,tempfile
sys.path.insert(0,'../../frames')
from native import check
if not __debug__:raise RuntimeError('assertions required')
with tempfile.TemporaryDirectory() as t:
 for f in ['eleven/7_constraint.obl','twelve/8_sixteen.obl','thirteen/9_prices.obl']:
    check(Path(sys.argv[1])/f,Path(t))
PY
lean --version
for f in eleven/Worst thirteen/Limit thirteen/Slab thirteen/Big twelve/Bound; do
 echo "$f"
 cp "$src/$f.lean" "$work/Test.lean"
 (cd "$work"; lean -j1 Test.lean) >"$work/lean"
 if grep -E 'sorry|^axiom |admit|error:|unsafe |^#eval|^run_tac' "$work/Test.lean" "$work/lean"; then exit 1;fi
 cat "$work/lean"
done
echo 'PASS independent Gram, contact, tube and footprint tests, native controls and selected source Lean. Bulk is separate.'
