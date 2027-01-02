#!/bin/bash
# brings run 106 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/once" || exit 1
mkdir -p ../w106/shots
cp ../w106/Once.lean ../w106/Once.log ../w106/once.mjs .
for f in once; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f once_obl.awk > G34.obl
"$OBL" run G34.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G34.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G34.obl > ../w106/flip.obl
  "$OBL" run ../w106/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w106/shots"
sed 's/PLATE-18-forced/PLATE-37-once/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w106/plates.mjs
node ../w106/plates.mjs "$PWD" "$S/joint/w106/shots"
ls ../w106/shots; tail -3 once.log | cut -c1-330
