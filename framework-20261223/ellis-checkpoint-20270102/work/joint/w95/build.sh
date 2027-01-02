#!/bin/bash
# brings run 95 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/judge" || exit 1
mkdir -p ../w95/shots
cp ../w95/Judge.lean ../w95/Judge.log ../w95/judge.mjs .
for f in judge; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f judge_obl.awk > G23.obl
"$OBL" run G23.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G23.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G23.obl > ../w95/flip.obl
  "$OBL" run ../w95/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w95/shots"
sed 's/PLATE-18-forced/PLATE-26-judge/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w95/plates.mjs
node ../w95/plates.mjs "$PWD" "$S/joint/w95/shots"
ls ../w95/shots; cat judge.log | cut -c1-330
