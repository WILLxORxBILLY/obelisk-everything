#!/bin/bash
# brings run 93 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/minus" || exit 1
mkdir -p ../w93/shots
cp ../w93/Minus.lean ../w93/Minus.log ../w93/rounds.mjs ../w93/rules.mjs ../w93/star.mjs ../w93/goes.mjs .
for f in rounds rules star goes; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f minus_obl.awk > G20.obl
"$OBL" run G20.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G20.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G20.obl > ../w93/flip.obl
  "$OBL" run ../w93/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w93/shots"
sed 's/PLATE-18-forced/PLATE-24-minus/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w93/plates.mjs
node ../w93/plates.mjs "$PWD" "$S/joint/w93/shots"
ls ../w93/shots; cat rounds.log rules.log star.log | cut -c1-260
