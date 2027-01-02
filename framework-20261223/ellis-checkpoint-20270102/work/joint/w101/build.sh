#!/bin/bash
# brings run 101 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/nearby" || exit 1
mkdir -p ../w101/shots
cp ../w101/Near.lean ../w101/Near.log ../w101/near.mjs .
for f in near; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f near_obl.awk > G29.obl
"$OBL" run G29.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G29.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G29.obl > ../w101/flip.obl
  "$OBL" run ../w101/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w101/shots"
sed 's/PLATE-18-forced/PLATE-32-near/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w101/plates.mjs
node ../w101/plates.mjs "$PWD" "$S/joint/w101/shots"
ls ../w101/shots; cat near.log | cut -c1-330
