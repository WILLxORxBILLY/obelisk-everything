#!/bin/bash
# Replay of run 94 (Ellis session, Jan 2, 2027). Needs bash, awk, node. No Python. About 30 seconds.
# Optional: OBL=/path/to/obelisk-lang ; LEAN_BIN=/path/to/lean-4.15.0/bin ; MATHPROJ=/path/to/a Mathlib v4.15.0 project.
set -uo pipefail
D="$(cd "$(dirname "$0")" && pwd)"; cd "$D"; T="$(mktemp -d)"; fail=0; export LC_ALL=C
ok() { echo "ok   $1"; }; bad() { echo "FAIL $1"; fail=1; }; same() { cmp -s "$1" "$2" && ok "$3" || bad "$3"; }
(sha256sum -c SHA256SUMS --quiet) && ok "SHA256SUMS" || bad "SHA256SUMS"
for f in share generic; do node --max-old-space-size=6000 $f.mjs > "$T/$f.log" & done; wait; for f in share generic; do same "$T/$f.log" $f.log "$f.log"; done
awk -f answer_obl.awk > "$T/G21.obl"; same "$T/G21.obl" G21.obl "G21.obl rebuilt byte for byte"; awk -f write_obl.awk > "$T/G22.obl"; same "$T/G22.obl" G22.obl "G22.obl rebuilt byte for byte"
mkdir "$T/p"; cp page.mjs atlas.src.html generic.log "$T/p/"; (cd "$T/p" && node page.mjs) || bad "page.mjs"; for f in atlas.html PLATE-25-answer.svg; do same "$T/p/$f" $f "$f rebuilt byte for byte"; done
if [ -n "${LEAN_BIN:-}" ] && [ -n "${MATHPROJ:-}" ]; then cp Answer.lean Write.lean "$T/"
  (export PATH="$LEAN_BIN:$PATH"; cd "$T"; LEAN_PATH="$(cd "$MATHPROJ" && lake env printenv LEAN_PATH | sed "s#\./\./#$MATHPROJ/#g")"; export LEAN_PATH; for f in Answer Write; do (lean $f.lean < /dev/null; echo "exit $?") > $f.log 2>&1; done) & P=$!
else echo "skip the proofs (set LEAN_BIN and MATHPROJ)"; P=; fi
if NODE_PATH="${NODE_PATH:-$(npm root -g 2>/dev/null)}" node -e 'require("playwright")' 2>/dev/null; then NODE_PATH="${NODE_PATH:-$(npm root -g)}" node check_page.mjs && ok "atlas.html in the browser" || bad "atlas.html"; else echo "skip the page check (no playwright)"; fi
if [ -n "${OBL:-}" ]; then for F in G21.obl G22.obl; do "$OBL" run $F > "$T/o.json" 2>&1; grep -q '"all_satisfied": *true' "$T/o.json" || bad "$F not satisfied"
  n=$(grep -cE '^(prove|refute) ' $F); b=0; for k in $(seq 1 "$n"); do awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' $F > "$T/flip.obl"; "$OBL" run "$T/flip.obl" > "$T/f.json" 2>/dev/null; [ "$(grep -o '"satisfied": *false' "$T/f.json" | wc -l)" = 1 ] || b=$((b+1)); done
  [ "$b" = 0 ] && ok "$F: $n judgments satisfied, each turned round alone is refused" || bad "$F: $b"; done; else echo "skip .obl (set OBL)"; fi
if [ -n "$P" ]; then wait $P; for f in Answer Write; do same "$T/$f.log" $f.log "$f.lean compiles, axioms as logged"; done; fi
rm -rf "$T"; exit $fail
