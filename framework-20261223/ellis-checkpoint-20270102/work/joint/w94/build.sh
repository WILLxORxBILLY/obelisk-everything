#!/bin/bash
# brings run 94 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/answer" || exit 1
mkdir -p ../w94/shots
cp ../w94/Answer.lean ../w94/Answer.log ../w94/share.mjs ../w94/generic.mjs .
for f in share generic; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f answer_obl.awk > G21.obl
"$OBL" run G21.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G21.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G21.obl > ../w94/flip.obl
  "$OBL" run ../w94/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w94/shots"
sed 's/PLATE-18-forced/PLATE-25-answer/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w94/plates.mjs
node ../w94/plates.mjs "$PWD" "$S/joint/w94/shots"
ls ../w94/shots; cat share.log generic.log | cut -c1-330
