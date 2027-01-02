#!/bin/bash
# brings run 88 into the report folder, runs the native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/time" || exit 1
mkdir -p ../w88/shots
cp ../w88/Time.lean ../w88/Time.log ../w88/kinds.lean ../w88/beat.mjs ../w88/laws.log ../w88/travel.log ../w88/exact.log .
cp ../w88/beatk.log signs.log; cp ../w88/beats.log speed.log
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f time_obl.awk > G15.obl
"$OBL" run G15.obl 2> ../w88/obl.err | grep -o '"all_satisfied": *[a-z]*'
head -3 ../w88/obl.err
for k in 1 2 3 4 5; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G15.obl > ../w88/flip.obl
  "$OBL" run ../w88/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w88/shots"
sed 's/PLATE-18-forced/PLATE-19-time/; s/height:430/height:346/; s/width:780/width:770/' ../w87/plates.mjs > ../w88/plates.mjs
node ../w88/plates.mjs "$PWD" "$S/joint/w88/shots"
ls ../w88/shots
