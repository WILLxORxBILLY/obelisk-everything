#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
if test "$#" -eq 0; then
  bash ../native/build.sh "$(git rev-parse --show-toplevel)" "$d/bin"
  x="$d/bin/obelisk-lang"
else
  x=$(realpath "$1")
fi
test -x "$x"
lean --version
python3 -c 'import sys,numpy;print(sys.version,numpy.__version__)'
for p in native route quartet dynamics; do
  python3 "$p.py" "$x" "$d/run" |diff "logs/$p.log" -
  echo "PASS $p including opposite native judgments"
done
python3 pool.py "$d/run" |diff logs/pool.log -
for p in data/*;do cmp "$p" "$d/run/${p##*/}";done
echo 'PASS regenerated native artifacts and pooled involution'
for p in physical helper;do python3 "$p.py" |diff "logs/$p.log" -; done
lean -DwarningAsError=true Guard.lean |diff logs/lean.log -
echo 'PASS E/U integer matrices, helper construction and Lean'
(cd distance; python3 check.py "$x" |diff check.log -; lean -DwarningAsError=true Pool.lean |diff lean.log -)
echo 'PASS single-copy distances, optimal pooled gaps and Lean'
bash intake/replay.sh
bash odd/replay.sh "$x"
echo 'Master VI replay passed'
