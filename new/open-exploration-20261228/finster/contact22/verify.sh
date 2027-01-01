#!/bin/sh
set -eu
cd "$(dirname "$0")"
origin=$(realpath "$1")
old=$(realpath "$2")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OMP_NUM_THREADS=2 OPENBLAS_NUM_THREADS=1
test -x "$B"
python3 -B -c 'import flint,sys,sympy;assert __debug__;print(sys.version.split()[0],sympy.__version__,flint.__version__)'
lean --version
(cd "$origin";sha256sum -c "$OLDPWD/origin.sha256") >"$work/pin"
echo "Pinned inputs $(wc -l <"$work/pin")"
sha256sum -c data.sha256 >"$work/data"
(cd kernel;sh verify.sh "$origin") >"$work/kernel"
cmp "$work/kernel" kernel/verify.log
cat "$work/kernel"
(cd local;sh replay.sh "$origin/fourteen") >"$work/local"
cmp "$work/local" local/replay.log
tail -3 "$work/local"
for name in observe replay check witness; do
 (cd sides;python3 -B "$name.py" "$origin/fourteen") >"$work/o"
 cmp "$work/o" "sides/$name.log"
 echo "sides/$name matched"
done
(cd ../closure20/extend;REBUILD=1 sh proof.sh "$old") >"$work/graft"
cmp "$work/graft" ../closure20/extend/proof.log
head -3 "$work/graft"
tail -1 "$work/graft"
for dir in transfer single force; do
 for p in replay check;do
   (cd "$dir";python3 -B "$p.py") >"$work/log"
   cmp "$work/log" "$dir/$p.log"
   echo "$dir/$p matched"
 done
done
(cd force; python3 -B native.py) >"$work/native"
cmp force/native.log "$work/native"
cat "$work/native"
for name in local/Local sides/Sides transfer/Bounds single/Stop;do
 (cd "$(dirname "$name")";lean -j1 "$(basename "$name").lean") >"$work/lean"
 cmp "$work/lean" "$(dirname "$name")/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$work/lean" "$name.lean"; then exit 1;fi
 echo "$name $(grep -c 'depends on axioms' "$work/lean") formal dependencies"
done
sha256sum -c data.sha256 >"$work/post"
cmp "$work/data" "$work/post"
echo "Reproduced $(wc -l <"$work/data") data hashes"
