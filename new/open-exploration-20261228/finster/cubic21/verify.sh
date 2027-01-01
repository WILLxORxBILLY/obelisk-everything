#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy;assert __debug__;print("SymPy",sympy.__version__)'
for dir in round moment iid dual cone stop cells pack rotate; do
 for file in replay check; do
  (cd "$dir" && python3 -B "$file.py") >"$tmp/out"
  cmp "$dir/$file.log" "$tmp/out"
  echo "$dir/$file matched"
 done
done
(cd ../closure20/native && python3 -B native.py) >"$tmp/out"
cmp ../closure20/native/native.log "$tmp/out"
cat "$tmp/out"
(cd ../closure20/complement && python3 -B native.py) >"$tmp/out"
cmp ../closure20/complement/native.log "$tmp/out"
cat "$tmp/out"
for f in round/Ellipse.lean moment/Moment.lean iid/IID.lean cone/Cone.lean stop/Tilt.lean cells/Groups.lean pack/Clifford.lean rotate/Rotation.lean;do
 dir=$(dirname "$f")
 (cd "$dir" && lean -j1 "$(basename "$f")") >"$tmp/out"
 cmp "$dir/lean.log" "$tmp/out"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/out" "$f";then exit 1;fi
 echo "$f $(grep -c 'axioms' "$tmp/out") axiom reports"
done
