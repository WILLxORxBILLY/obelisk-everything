#!/bin/bash
# brings run 99 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/share" || exit 1
mkdir -p ../w99/shots
cp ../w99/Shared.lean ../w99/Shared.log ../w99/shared.mjs .
for f in shared; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f shared_obl.awk > G27.obl
"$OBL" run G27.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G27.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G27.obl > ../w99/flip.obl
  "$OBL" run ../w99/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w99/shots"
sed 's/PLATE-18-forced/PLATE-30-share/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w99/plates.mjs
node ../w99/plates.mjs "$PWD" "$S/joint/w99/shots"
ls ../w99/shots; head -4 shared.log | cut -c1-330
