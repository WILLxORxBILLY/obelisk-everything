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
python3 -c 'import sys,numpy,sympy;print(sys.version,numpy.__version__,sympy.__version__)'
for p in native controls;do
    python3 "$p.py" "$x" "$d/run" |diff "logs/$p.log" -
    echo "PASS $p, affirmative and opposite native judgments"
done
for p in data/*;do cmp "$p" "$d/run/${p##*/}";done
lean -DwarningAsError=true Cut.lean |diff logs/lean.log -
echo 'PASS regenerated native artifacts and eight Lean components'
for stage in port panels intake;do bash "$stage/replay.sh" "$x"; done
echo 'Master VII replay passed'
