#!/bin/bash
# Replay of run 81 (Ellis session, Jan 1, 2027). Needs bash, awk, node. No Python. Under a minute.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
awk -f ways_obl.awk > "$T/G7.obl"; same "$T/G7.obl" G7.obl "G7.obl rebuilt byte for byte"
mkdir "$T/p"; cp count.js allways.log page.mjs atlas.src.html "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-12-ways.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then F=G7.obl; "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN_BIN:-}" ]; then export PATH="$LEAN_BIN:$PATH"; ulimit -s unlimited; cp allways.lean Ways.lean "$T/"
  (cd "$T" && lean -c k.c allways.lean > /dev/null < /dev/null && leanc -O3 k.c -o allways.bin && ./allways.bin > allways.log); same "$T/allways.log" allways.log "allways.log"
  if [ -n "${MATHPROJ:-}" ]; then (cd "$MATHPROJ" && lake env lean "$T/Ways.lean" < /dev/null; echo "exit $?") > "$T/Ways.log" 2>&1; same "$T/Ways.log" Ways.log "Ways.lean compiles, axioms as logged"; else echo "skip the proofs (set MATHPROJ)"; fi
else echo "skip the Lean program and proofs (set LEAN_BIN)"; fi
rm -rf "$T"; exit $fail
