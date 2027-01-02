#!/bin/bash
# brings run 90 into the report folder, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/start" || exit 1
mkdir -p ../w90/shots ../w90/out
cp ../w90/Start.lean ../w90/Start.log ../w90/kinds.mjs ../w90/mix.mjs ../w90/kinds.log .
[ -f ../w90/out/mix.log ] || bash counts.sh ../w90/out
cp ../w90/out/mix.log .
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f start_obl.awk > G17.obl
"$OBL" run G17.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
for k in 1 2 3 4 5 6 7 8; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G17.obl > ../w90/flip.obl
  "$OBL" run ../w90/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w90/shots"
sed 's/PLATE-18-forced/PLATE-21-start/; s/height:430/height:384/; s/width:780/width:760/' ../w87/plates.mjs > ../w90/plates.mjs
node ../w90/plates.mjs "$PWD" "$S/joint/w90/shots"
ls ../w90/shots
