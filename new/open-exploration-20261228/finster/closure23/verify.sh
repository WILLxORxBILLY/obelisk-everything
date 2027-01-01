#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OPENBLAS_NUM_THREADS=1
test -x "$B"
python3 -B -c 'import sys,numpy,sympy;assert __debug__;print(sys.version.split()[0],numpy.__version__,sympy.__version__)'
lean --version
sha256sum -c data.sha256 > "$work/start"
if [ "$#" -eq 1 ]; then
 old=$(realpath "$1")
 (cd ../closure20/extend; OMP_NUM_THREADS=2 REBUILD=1 sh proof.sh "$old") >"$work/graft"
 cmp ../closure20/extend/proof.log "$work/graft"
 echo "Report 120 refinement regenerated and verified" >&2
fi
for name in phase/check star/check star/replay pauli/check pauli/replay pauli/width pauli/second relative/check relative/replay switch/check switch/replay switch/native envelope/check envelope/replay; do
 (cd "$(dirname "$name")";python3 -B "$(basename "$name").py") >"$work/out"
 cmp "$work/out" "$name.log"
 echo "$name matched"
 cat "$work/out"
done
(cd four;sh replay.sh) >"$work/out"
cmp four/replay.log "$work/out"
cat "$work/out"
for name in phase/Jump star/Star pauli/Pauli pauli/Width four/Four relative/Collision switch/Bias envelope/Roots; do
 (cd "$(dirname "$name")";lean -j1 "$(basename "$name").lean") >"$work/out"
 log=lean
 if [ "$name" = pauli/Width ]; then log=widthlean; fi
 cmp "$work/out" "$(dirname "$name")/$log.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$work/out" "$name.lean"; then exit 1;fi
 echo "$name $(grep -c 'depends on axioms' "$work/out") formal dependencies"
done
(cd atlas;sha256sum -c images.sha256;python3 -B build.py)
sha256sum -c data.sha256 >"$work/post"
cmp "$work/start" "$work/post"
echo "Reproduced $(wc -l <"$work/post") data files"
