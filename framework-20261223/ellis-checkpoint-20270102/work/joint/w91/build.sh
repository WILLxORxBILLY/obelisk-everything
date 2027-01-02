#!/bin/bash
# brings run 91 into the report folder, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/first" || exit 1
mkdir -p ../w91/shots
cp ../w91/First.lean ../w91/First.log ../w91/kind.mjs ../w91/orders.mjs .
node orders.mjs > orders.log || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f first_obl.awk > G18.obl
"$OBL" run G18.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G18.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G18.obl > ../w91/flip.obl
  "$OBL" run ../w91/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w91/shots"
sed 's/PLATE-18-forced/PLATE-22-first/; s/height:430/height:342/; s/width:780/width:760/' ../w87/plates.mjs > ../w91/plates.mjs
node ../w91/plates.mjs "$PWD" "$S/joint/w91/shots"
ls ../w91/shots
