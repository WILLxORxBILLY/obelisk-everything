#!/bin/bash
# Replay of run 78 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. Under a minute.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project ; SPEED=/path/to/checks/EllisSpeed.lean if it is not at ../../checks
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f links_obl.awk > "$T/G3.obl"; same "$T/G3.obl" G3.obl "G3.obl rebuilt byte for byte"
mkdir "$T/p"; cp ways.js kept.log page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-8-links.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G3.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp kept.lean past.lean depth.lean Links.lean "$T/"
  (cd "$T" && lean -c k.c kept.lean > /dev/null && leanc -O3 k.c -o kept.bin && ./kept.bin 7 > kept.log); same "$T/kept.log" kept.log "kept.log"
  (cd "$T" && lean -c q.c past.lean > /dev/null < /dev/null && leanc -O3 q.c -o past.bin && ./past.bin 5 | sed 's/, by \[.*clashes/; clashes/' > past.log); same "$T/past.log" past.log "past.log"
  (cd "$T" && lean -c d.c depth.lean > /dev/null < /dev/null && leanc -O3 d.c -o depth.bin && ./depth.bin 5 > depth.log); same "$T/depth.log" depth.log "depth.log"
  P="${SPEED:-$D/../../checks/EllisSpeed.lean}"
  if [ -n "${MATHPROJ:-}" ] && [ -f "$P" ]; then export LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g"):$T"; cp "$P" "$T/Speed.lean"
    (cd "$T" && lean -o Speed.olean Speed.lean > /dev/null && (lean Links.lean; echo "exit $?") > Links.log 2>&1); same "$T/Links.log" Links.log "Links.lean compiles on run 15's file, axioms as logged"; else echo "skip the proofs (set MATHPROJ; needs checks/EllisSpeed.lean)"; fi
else echo "skip the Lean program and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail
