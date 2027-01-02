#!/bin/bash
# brings run 98 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/corner" || exit 1
mkdir -p ../w98/shots
cp ../w98/Corner.lean ../w98/Corner.log ../w98/corner.mjs .
for f in corner; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f corner_obl.awk > G26.obl
"$OBL" run G26.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G26.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G26.obl > ../w98/flip.obl
  "$OBL" run ../w98/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w98/shots"
sed 's/PLATE-18-forced/PLATE-29-corner/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w98/plates.mjs
node ../w98/plates.mjs "$PWD" "$S/joint/w98/shots"
ls ../w98/shots; cat corner.log | cut -c1-330
