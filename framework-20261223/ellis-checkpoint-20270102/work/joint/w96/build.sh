#!/bin/bash
# brings run 96 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/onei" || exit 1
mkdir -p ../w96/shots
cp ../w96/OneI.lean ../w96/OneI.log ../w96/places.mjs .
for f in places; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f onei_obl.awk > G24.obl
"$OBL" run G24.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G24.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G24.obl > ../w96/flip.obl
  "$OBL" run ../w96/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w96/shots"
sed 's/PLATE-18-forced/PLATE-27-onei/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w96/plates.mjs
node ../w96/plates.mjs "$PWD" "$S/joint/w96/shots"
ls ../w96/shots; head -20 places.log | cut -c1-330
