#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
src=$(realpath "${1:?pass directory finster-20261230 from b0e26f1e}")
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint,zstandard;assert __debug__;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__,"zstandard",zstandard.__version__)'
here=$PWD
(cd "$src" && sha256sum -c "$here/endpoint/source.sha256") > "$tmp/pin"
test "$(wc -l < "$tmp/pin")" = 134
echo '134 pinned files verified'
check(){
  (cd "$1"; python3 -B "$2.py") > "$tmp/log"
  cmp "$tmp/log" "$1/${3:-$2}.log"
  echo "$1/$2 passed and log matched"
}
for d in slice wall obstruction population; do check "$d" check; check "$d" replay;done
for f in rotation tree tree_replay rankone; do check wall "$f";done
for f in floor high scalar low_replay high_replay scalar_replay; do check adj "$f";done
(cd ../support/triples; python3 -B replay.py) > "$tmp/harm"
cmp "$tmp/harm" obstruction/harmonic.log
cat "$tmp/harm"
for f in slice/Slice.lean wall/Wall.lean adj/Adj.lean obstruction/Orders.lean population/Charge.lean;do
 dir=$(dirname "$f")
 (cd "$dir";lean -j1 "$(basename "$f")") > "$tmp/log"
 cmp "$tmp/log" "$dir/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'depends on axioms' "$tmp/log") axiom reports"
done
cd endpoint
sh independent.sh "$src" >"$tmp/tests"
cmp "$tmp/tests" independent.log
tail -1 "$tmp/tests"
python3 -B defect.py "$src" >"$tmp/d"
cmp "$tmp/d" defect.log
cat "$tmp/d"
sh coverage.sh "$src" radii >"$tmp/r"
tail -n +2 "$tmp/r" | cmp - radii.log
tail -1 "$tmp/r"
echo 'PASS reports 61–66 control checks. Bulk trees replay separately. Upper global comparison OPEN.'
