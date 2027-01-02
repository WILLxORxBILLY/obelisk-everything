#!/bin/bash
# brings run 109 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/join" || exit 1
mkdir -p ../w109/shots
cp ../w109/Join.lean ../w109/Join.log ../w109/join.mjs .
for f in join; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f join_obl.awk > G37.obl
"$OBL" run G37.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G37.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G37.obl > ../w109/flip.obl
  "$OBL" run ../w109/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w109/shots"
sed 's/PLATE-18-forced/PLATE-41-join/; s/height:430/height:356/; s/width:780/width:740/' ../w87/plates.mjs > ../w109/plates.mjs
node ../w109/plates.mjs "$PWD" "$S/joint/w109/shots"
ls ../w109/shots; tail -3 join.log | cut -c1-330
