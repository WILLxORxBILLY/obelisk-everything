#!/bin/bash
# brings run 92 into the report folder, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/who" || exit 1
mkdir -p ../w92/shots
cp ../w92/Who.lean ../w92/Who.log ../w92/alike.mjs .
node alike.mjs > alike.log || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f who_obl.awk > G19.obl
"$OBL" run G19.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G19.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G19.obl > ../w92/flip.obl
  "$OBL" run ../w92/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w92/shots"
sed 's/PLATE-18-forced/PLATE-23-who/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w92/plates.mjs
node ../w92/plates.mjs "$PWD" "$S/joint/w92/shots"
ls ../w92/shots
