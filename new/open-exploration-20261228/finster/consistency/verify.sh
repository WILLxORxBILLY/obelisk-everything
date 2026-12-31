#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint,zstandard;assert __debug__;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__,"zstandard",zstandard.__version__)'
check(){
 (cd "$1"; python3 -B "$2.py") > "$tmp/log"
 cmp "$tmp/log" "$1/$2.log"
 echo "$1/$2 passed and log matched"
}
for d in law extension selector tensor charge contact; do
 check "$d" check
 if test -e "$d/replay.py";then check "$d" replay;fi
done
check tensor blocks
check tensor block_replay
(cd bulk; python3 -B coverage.py) > "$tmp/union"
cmp "$tmp/union" bulk/coverage.csv
python3 -B coverage.py
for f in law/Law.lean extension/Extension.lean selector/Selector.lean tensor/Tensor.lean charge/Compact.lean contact/Contact.lean packing/Packing.lean bulk/Charge.lean; do
 dir=$(dirname "$f")
 (cd "$dir";lean -j1 "$(basename "$f")") > "$tmp/log"
 cmp "$tmp/log" "$dir/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'depends on axioms' "$tmp/log") axiom reports"
done
echo 'PASS 67–74 controls. Upper endpoint numeric replay is separate. Unrestricted lower crossing OPEN.'
