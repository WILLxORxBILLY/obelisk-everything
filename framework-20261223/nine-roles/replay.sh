#!/bin/bash
# Reruns everything in this folder and compares. Needs python3 and gcc. Optional: OBL=/path/obelisk-lang ; MATHPROJ=/path/Mathlib-v4.15.0-project ; LEAN_BIN=/path/lean-4.15.0/bin
set -uo pipefail; D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; ok(){ echo "ok   $1"; }; bad(){ echo "FAIL $1"; touch "$T/fail"; }; N=all-seeds-shortest-replay.json; P=new/joint-acquisition-frontier/$N
mkdir -p "$T/in" "$T/w/obl" "$T/l"; if [ -f "$D/$N" ]; then cp "$D/$N" "$T/in/"; else git show 40fa2e77f:$P > "$T/in/$N" 2>/dev/null || { git fetch -q origin research/joint-acquisition-frontier-20261231 && git show FETCH_HEAD:$P > "$T/in/$N"; } 2>/dev/null; fi
[ "$(sha256sum < "$T/in/$N" | cut -c1-64)" = "619944390ca94fa2d163528e96f0d8cd5c403e261c8c217209ce5cbd342b9747" ] && ok "the 270 banks are the pinned ones" || bad "the 270 banks"
cp nine.py plates.py "$T/w/"; cp obl/gen.py "$T/w/obl/"; gcc -O2 -o "$T/back" back.c && gcc -O2 -o "$T/length" length.c || bad "gcc"
( python3 -I "$T/w/nine.py" "$T/in" "$T/back" > "$T/n.log" 2>&1 && cmp -s "$T/n.log" nine.log && cmp -s "$T/w/nine.json" nine.json && ok "nine.py as logged" || bad "nine.py"
  "$T/length" > "$T/len.log" && cmp -s "$T/len.log" length.log && ok "length.c as logged" || bad "length.c" ) &
( python3 -I "$T/w/plates.py" && for f in PLATE-*.svg; do cmp -s "$T/w/$f" "$f" && ok "$f" || bad "$f"; done
  python3 -I "$T/w/obl/gen.py" && cmp -s "$T/w/obl/Nine.obl" obl/Nine.obl && ok "Nine.obl rebuilt byte for byte" || bad "Nine.obl"
  if [ -n "${OBL:-}" ]; then python3 -I obl/flip.py "$OBL" obl/Nine.obl > "$T/o.log" && ok "$(cat "$T/o.log")" || bad "Nine.obl in the language"; else echo "skip .obl (set OBL)"; fi ) &
if [ -n "${MATHPROJ:-}" ] && [ -n "${LEAN_BIN:-}" ]; then
  if [ -f PClosure.lean ]; then cp PClosure.lean "$T/l/"; else cp ../primitive-closure/Closure.lean "$T/l/PClosure.lean"; fi; cp OddRing.lean NineRoles.lean "$T/l/"
  LP="$(cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env printenv LEAN_PATH | tr ':' '\n' | sed "s|^\./|$MATHPROJ/|" | paste -sd:)"; cd "$T/l"; export LEAN_PATH="$LP:$T/l"
  if "$LEAN_BIN/lean" -o PClosure.olean PClosure.lean > /dev/null 2>&1; then for f in OddRing NineRoles; do ( "$LEAN_BIN/lean" $f.lean > $f.out 2>&1 && cmp -s $f.out "$D/$f.log" && ok "$f.lean compiles, axioms as logged" || bad "$f.lean" ) & done; else bad "step 282's Closure.lean"; fi; cd "$D"
else echo "skip Lean (set MATHPROJ and LEAN_BIN)"; fi
wait; sha256sum -c SHA256SUMS --quiet && ok "SHA256SUMS" || bad "SHA256SUMS"
r=0; [ -e "$T/fail" ] && r=1; rm -rf "$T"; exit $r
