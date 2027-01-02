#!/bin/bash
# brings run 97 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/keep" || exit 1
mkdir -p ../w97/shots
cp ../w97/Keep.lean ../w97/Keep.log ../w97/keep.mjs ../w97/own.mjs .
for f in keep own; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f keep_obl.awk > G25.obl
"$OBL" run G25.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G25.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G25.obl > ../w97/flip.obl
  "$OBL" run ../w97/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w97/shots"
sed 's/PLATE-18-forced/PLATE-28-keep/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w97/plates.mjs
node ../w97/plates.mjs "$PWD" "$S/joint/w97/shots"
ls ../w97/shots; cat keep.log | cut -c1-330
