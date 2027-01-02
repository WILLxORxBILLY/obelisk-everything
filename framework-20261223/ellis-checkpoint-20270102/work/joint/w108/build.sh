#!/bin/bash
# brings run 108 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/far" || exit 1
mkdir -p ../w108/shots
cp ../w108/Far.lean ../w108/Far.log ../w108/far.mjs ../w108/made.mjs .
for f in far made; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f far_obl.awk > G36.obl
"$OBL" run G36.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G36.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G36.obl > ../w108/flip.obl
  "$OBL" run ../w108/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w108/shots"
sed 's/PLATE-18-forced/PLATE-39-far/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w108/plates.mjs
node ../w108/plates.mjs "$PWD" "$S/joint/w108/shots"
ls ../w108/shots; tail -3 far.log | cut -c1-330
