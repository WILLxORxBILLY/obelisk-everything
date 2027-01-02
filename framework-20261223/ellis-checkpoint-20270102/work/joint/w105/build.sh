#!/bin/bash
# brings run 105 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/three" || exit 1
mkdir -p ../w105/shots
cp ../w105/Three.lean ../w105/Three.log ../w105/three.mjs .
for f in three; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f three_obl.awk > G33.obl
"$OBL" run G33.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G33.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G33.obl > ../w105/flip.obl
  "$OBL" run ../w105/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w105/shots"
sed 's/PLATE-18-forced/PLATE-36-three/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w105/plates.mjs
node ../w105/plates.mjs "$PWD" "$S/joint/w105/shots"
ls ../w105/shots; tail -3 three.log | cut -c1-330
