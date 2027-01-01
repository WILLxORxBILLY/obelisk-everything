#!/bin/bash
# Reruns everything in this folder and compares. Needs python3. Optional: OBL=/path/obelisk-lang ; MATHPROJ=/path/Mathlib-v4.15.0-project ; LEAN_BIN=/path/lean-4.15.0/bin
set -uo pipefail; D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; ok(){ echo "ok   $1"; }; bad(){ echo "FAIL $1"; touch "$T/fail"; }; N=all-seeds-shortest-replay.json; P=new/joint-acquisition-frontier/$N; export PYTHONDONTWRITEBYTECODE=1
mkdir -p "$T/w/obl"; if [ -f "$D/$N" ]; then cp "$D/$N" "$T/"; else git show 40fa2e77f:$P > "$T/$N" 2>/dev/null || { git fetch -q origin research/joint-acquisition-frontier-20261231 && git show FETCH_HEAD:$P > "$T/$N"; } 2>/dev/null; fi
[ "$(sha256sum < "$T/$N" | cut -c1-64)" = "619944390ca94fa2d163528e96f0d8cd5c403e261c8c217209ce5cbd342b9747" ] && ok "the 270 banks are the pinned ones" || bad "the 270 banks"
cp *.py "$T/w/"; cp obl/gen.py "$T/w/obl/"; W="$T/w"
( python3 "$W/entry.py" | sed -E 's/ [0-9.]+$//' > "$T/entry.log"; cmp -s "$T/entry.log" entry.log && ok "entry.py as logged" || bad "entry.py"
  python3 "$W/whole.py" "$W" 2>/dev/null > "$T/whole.log"; cmp -s "$T/whole.log" whole.log && ok "whole.py as logged" || bad "whole.py"
  python3 "$W/mixed.py" "$W" > "$T/mixed.log"; cmp -s "$T/mixed.log" mixed.log && ok "mixed.py as logged" || bad "mixed.py" ) &
( python3 "$W/signed.py" "$W" 2>/dev/null > "$T/signed.log"; cmp -s "$T/signed.log" signed.log && ok "signed.py as logged" || bad "signed.py"
  python3 "$W/rest.py" "$W" "$T/$N" > "$T/rest.log"; cmp -s "$T/rest.log" rest.log && ok "rest.py as logged" || bad "rest.py" ) &
( python3 -I "$W/plates.py" && for f in PLATE-*.svg; do cmp -s "$W/$f" "$f" && ok "$f" || bad "$f"; done
  python3 -I "$W/obl/gen.py"; for f in Shared Apart; do cmp -s "$W/obl/$f.obl" obl/$f.obl && ok "$f.obl rebuilt byte for byte" || bad "$f.obl"; done
  if [ -n "${OBL:-}" ]; then for f in Shared Apart; do python3 -I obl/flip.py "$OBL" obl/$f.obl > "$T/$f.o" && ok "$(cat "$T/$f.o")" || bad "$f.obl in the language"; done; else echo "skip .obl (set OBL)"; fi ) &
if [ -n "${MATHPROJ:-}" ] && [ -n "${LEAN_BIN:-}" ]; then ( cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env lean "$D/Fork.lean" > "$T/Fork.log" 2>&1 && cmp -s "$T/Fork.log" "$D/Fork.log" && ok "Fork.lean compiles, axioms as logged" || bad "Fork.lean" ) & else echo "skip Lean (set MATHPROJ and LEAN_BIN)"; fi
wait; sha256sum -c SHA256SUMS --quiet && ok "SHA256SUMS" || bad "SHA256SUMS"
r=0; [ -e "$T/fail" ] && r=1; rm -rf "$T"; exit $r
