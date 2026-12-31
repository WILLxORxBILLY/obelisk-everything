#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy;assert __debug__;print("SymPy",sympy.__version__)'
if test -n "${PEER:-}";then cmp bank/Switch.obl "$PEER/Switch.obl";fi
(cd bank; sha256sum -c switch.sha256)
echo "Pinned switch bytes match"
for t in bank probes inverse graph cone harmonic; do
 for p in replay check gram;do
  if test -f "$t/$p.py"; then
   (cd "$t"; python3 -B "$p.py") >"$d/log"
   cmp "$d/log" "$t/$p.log"
   echo "$t/$p matched"
  fi
 done
done
for f in bank/Petals.lean inverse/Pressure.lean cone/Slice.lean harmonic/Cost.lean;do
 t=$(dirname "$f")
 (cd "$t";lean -j1 "$(basename "$f")") >"$d/log"
 cmp "$d/log" "$t/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$d/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'axioms' "$d/log") axiom reports"
done
