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
for d in order kernel probes spectra competitors controlled reversal; do
 check "$d" check
 check "$d" replay
done
check probes radial
check spectra fixture
check competitors contacts
for f in order/Depth.lean kernel/Rank.lean probes/Contact.lean spectra/Packets.lean competitors/Sector.lean controlled/Reference.lean reversal/Bias.lean; do
 dir=$(dirname "$f")
 (cd "$dir"; lean -j1 "$(basename "$f")") > "$tmp/log"
 cmp "$tmp/log" "$dir/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'depends on axioms' "$tmp/log") axiom reports"
done
echo 'PASS 75–81. This driver tests the lower crossing results only.'
