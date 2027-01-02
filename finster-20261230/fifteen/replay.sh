#!/bin/bash
# Replay of FIFTEEN (why four ways). About 7 minutes on one core; the searches are the slow part (add  quick  to leave them out).
# Needs python3 with numpy.  Optional: OBL=/path/to/obelisk-lang ; LEAN=/path/to/lean-4.15.0/bin/lean with LEAN_PATH set for Mathlib v4.15.0
set -u; cd "$(dirname "$0")"; export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1; T=$(mktemp -d); bad=0
same() { if cmp -s "$1" "$2"; then echo "ok   $3"; else echo "FAIL $3"; bad=1; fi; }
sha256sum -c --quiet SHA256SUMS && echo "ok   checksums" || { echo "FAIL checksums"; bad=1; }
for f in count made states apart share mark noarrow corner; do python3 $f.py > $T/$f.log; same $T/$f.log $f.log "$f.py gives its log"; done
(cd $T && python3 "$OLDPWD/ways_obl.py" > /dev/null); same $T/ways.obl ways.obl "ways.obl rebuilt byte for byte"
if python3 -c "import networkx" 2>/dev/null; then for f in attacks unit two kept keptwo onetime; do python3 $f.py > $T/$f.log; same $T/$f.log $f.log "$f.py gives its log"; done; python3 places.py > $T/places.log; same $T/places.log places.log "places.py gives its log (995 linked starts)"; else echo "skip attacks, unit, two, kept, keptwo, onetime, places (need networkx)"; fi
if [ "${1:-}" != quick ]; then python3 countlaw.py > $T/c.log; a=$(grep -c "of these below 1e-6: 0" $T/c.log); b=$(grep "^10 points" $T/c.log | grep -cv "1e-6: 0$"); [ "$a" = 2 ] && [ "$b" = 1 ] && echo "ok   ten points none with another are found, eleven and twelve never" || { echo "FAIL countlaw"; bad=1; }; fi
if [ -n "${OBL:-}" ]; then for o in ways carry place; do n=$(grep -cE '^(prove|refute) ' $o.obl); "$OBL" run $o.obl | grep -q '"all_satisfied": *true' || { echo "FAIL $o.obl"; bad=1; }; k=0
  for i in $(seq 1 $n); do awk -v i=$i '/^(prove|refute) /{c++; if(c==i){if($1=="prove")sub(/^prove/,"refute");else sub(/^refute/,"prove")}}{print}' $o.obl > $T/f.obl; [ "$("$OBL" run $T/f.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l)" = 1 ] && k=$((k+1)); done
  [ $k = $n ] && echo "ok   $o.obl: $n judgments satisfied, each turned round alone is refused" || { echo "FAIL $o.obl flips"; bad=1; }; done; else echo "skip .obl (set OBL)"; fi
if [ -n "${LEAN:-}" ]; then for f in Ways States AnyLaw Place Unit Twin KeptTime OneTime NoArrow; do "$LEAN" $f.lean > $T/$f.log 2>&1; r=$?; same $T/$f.log $f.log "$f.lean compiles (exit $r), axioms as logged"; [ $r = 0 ] || bad=1; done; else echo "skip Lean (set LEAN and LEAN_PATH)"; fi
rm -rf "$T"; [ $bad = 0 ] && echo "ALL OK" || echo "SOMETHING FAILED"; exit $bad
