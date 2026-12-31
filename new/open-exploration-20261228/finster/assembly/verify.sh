#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy;assert __debug__;print("SymPy",sympy.__version__)'
node --version
(cd audit/original; sha256sum -c ../sources.sha256
 node verify.mjs >"$d/js"
 cmp "$d/js" checks.json
 node reuse-check.mjs >"$d/js"
 cmp "$d/js" reuse-checks.json)
echo 'Both pinned JS logs reproduced'
for t in audit bridge dual six global panel; do
 for p in replay check gram;do
  if test -f "$t/$p.py"; then
   (cd "$t"; python3 -B "$p.py") >"$d/log"
   cmp "$d/log" "$t/$p.log"
   echo "$t/$p matched"
  fi
 done
done
for f in bridge/Lift.lean six/Controls.lean global/Budget.lean panel/Panel.lean;do
 t=$(dirname "$f")
 (cd "$t";lean -j1 "$(basename "$f")") >"$d/log"
 cmp "$d/log" "$t/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$d/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'axioms' "$d/log") axiom reports"
done
