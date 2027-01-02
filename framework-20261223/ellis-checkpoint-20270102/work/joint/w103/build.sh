#!/bin/bash
# brings run 103 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/hold" || exit 1
mkdir -p ../w103/shots
cp ../w103/Hold.lean ../w103/Hold.log ../w103/forget.mjs ../w103/keep.mjs .
for f in forget keep; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f hold_obl.awk > G31.obl
"$OBL" run G31.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G31.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G31.obl > ../w103/flip.obl
  "$OBL" run ../w103/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w103/shots"
sed 's/PLATE-18-forced/PLATE-34-hold/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w103/plates.mjs
node ../w103/plates.mjs "$PWD" "$S/joint/w103/shots"
ls ../w103/shots; head -2 forget.log | cut -c1-330
