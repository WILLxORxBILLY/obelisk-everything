#!/bin/bash
# brings run 100 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/rest" || exit 1
mkdir -p ../w100/shots
cp ../w100/Rest.lean ../w100/Rest.log ../w100/rest.mjs .
for f in rest; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f rest_obl.awk > G28.obl
"$OBL" run G28.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G28.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G28.obl > ../w100/flip.obl
  "$OBL" run ../w100/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w100/shots"
sed 's/PLATE-18-forced/PLATE-31-rest/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w100/plates.mjs
node ../w100/plates.mjs "$PWD" "$S/joint/w100/shots"
ls ../w100/shots; head -8 rest.log | cut -c1-330
