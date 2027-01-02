#!/bin/bash
# brings run 89 into the report folder, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/four" || exit 1
mkdir -p ../w89/shots
cp ../w89/Four.lean ../w89/Four.log ../w89/out/ways.log ../w89/out/sets.log .
sed -i 's/print "case ef = \[e, f\]"/print "case asa = [a]"; print "case asb = [b]"/; s/compare(other(e, f), \[a\])/compare(other(e, f), asa)/; s/compare(other(e, f), \[b\])/compare(other(e, f), asb)/' four_obl.awk
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f four_obl.awk > G16.obl
"$OBL" run G16.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
for k in 1 2 3 4 5; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G16.obl > ../w89/flip.obl
  "$OBL" run ../w89/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w89/shots"
sed 's/PLATE-18-forced/PLATE-20-four/; s/height:430/height:414/; s/width:780/width:792/' ../w87/plates.mjs > ../w89/plates.mjs
node ../w89/plates.mjs "$PWD" "$S/joint/w89/shots"
ls ../w89/shots
