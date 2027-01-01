#!/bin/bash
# Reruns everything in this folder and compares. Optional: OBL=/path/obelisk-lang ; MATHPROJ=/path/Mathlib-v4.15.0-project ; LEAN_BIN=/path/lean-4.15.0/bin ; PACKET=/path/packet.csv
set -uo pipefail; D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; ok(){ echo "ok   $1"; }; bad(){ echo "FAIL $1"; fail=1; }
P="${PACKET:-$D/packet.csv}"; [ -f "$P" ] || { P="$T/packet.csv"; git show 2b2d9ef66a8a87ebc51878d7e3932691e4f7b202:new/entropy-geometric-frontier-20261228/marked/packet.csv > "$P" 2>/dev/null || { (git fetch -q --depth=1 origin 2b2d9ef66a8a87ebc51878d7e3932691e4f7b202 && git show 2b2d9ef66a8a87ebc51878d7e3932691e4f7b202:new/entropy-geometric-frontier-20261228/marked/packet.csv > "$P") 2>/dev/null; }; }
[ "$(sha256sum < "$P" | cut -c1-64)" = "109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034" ] && ok "packet.csv is the pinned one" || bad "packet.csv"
mkdir -p "$T/w/obl"; cp battery.py plates.py "$T/w/"; cp obl/gen_native.py "$T/w/obl/"
python3 -I "$T/w/battery.py" "$P" > "$T/b.log" 2>&1 && cmp -s "$T/b.log" battery.log && cmp -s "$T/w/battery.json" battery.json && ok "battery.py as logged" || bad "battery.py"
python3 -I "$T/w/plates.py" && for f in PLATE-*.svg; do cmp -s "$T/w/$f" "$f" && ok "$f" || bad "$f"; done
python3 -I "$T/w/obl/gen_native.py" && cmp -s "$T/w/obl/Native.obl" obl/Native.obl && ok "Native.obl rebuilt byte for byte" || bad "Native.obl"
if [ -n "${OBL:-}" ]; then python3 -I obl/flip.py "$OBL" obl/Native.obl > "$T/o.log" && ok "$(cat "$T/o.log")" || bad "Native.obl in the language"; else echo "skip .obl (set OBL)"; fi
if [ -n "${MATHPROJ:-}" ] && [ -n "${LEAN_BIN:-}" ]; then (cd "$MATHPROJ" && PATH="$LEAN_BIN:$PATH" lake env lean "$D/Closure.lean") > "$T/l.log" 2>&1 && cmp -s "$T/l.log" Closure.log && ok "Closure.lean compiles, axioms as logged" || bad "Closure.lean"; else echo "skip Lean (set MATHPROJ and LEAN_BIN)"; fi
C="$D/../checks"; N="$D/../../new/primitive-closure"
if [ -n "${LEAN_BIN:-}" ] && [ -f "$N/Audit47.lean" ]; then mkdir "$T/c"; for f in Worlds Past Flight Count Audit44 Happen Two Audit46; do cp "$C/$f.lean" "$T/c/"; done; cp "$N/Closure.lean" "$N/Audit47.lean" ThreeHits.lean "$T/c/"
  (cd "$T/c"; export LEAN_PATH="$T/c"; for f in Worlds Past Flight Count Audit44 Happen Two Audit46 Closure Audit47; do "$LEAN_BIN/lean" -o $f.olean $f.lean > /dev/null 2>&1 || exit 1; done; "$LEAN_BIN/lean" ThreeHits.lean) > "$T/h.log" 2>&1 && cmp -s "$T/h.log" ThreeHits.log && ok "ThreeHits.lean compiles on the Lincoln session's files" || bad "ThreeHits.lean"
else echo "skip ThreeHits (set LEAN_BIN, and the Lincoln session's files beside)"; fi
sha256sum -c SHA256SUMS --quiet && ok "SHA256SUMS" || bad "SHA256SUMS"
rm -rf "$T"; exit $fail
