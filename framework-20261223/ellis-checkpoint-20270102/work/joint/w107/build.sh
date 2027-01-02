#!/bin/bash
# brings run 107 into the report folder, runs programs and native file, builds page and plate
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/where" || exit 1
mkdir -p ../w107/shots
cp ../w107/Where.lean ../w107/Where.log ../w107/where.mjs .
for f in where; do node --max-old-space-size=6000 $f.mjs > $f.log & done
wait
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f where_obl.awk > G35.obl
"$OBL" run G35.obl 2>&1 | grep -o '"all_satisfied": *[a-z]*\|rror.*' | head -3
n=$(grep -cE '^(prove|refute) ' G35.obl)
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G35.obl > ../w107/flip.obl
  "$OBL" run ../w107/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && timeout 60 node check_page.mjs "$S/joint/w107/shots"
sed 's/PLATE-18-forced/PLATE-38-where/; s/height:430/height:344/; s/width:780/width:740/' ../w87/plates.mjs > ../w107/plates.mjs
node ../w107/plates.mjs "$PWD" "$S/joint/w107/shots"
ls ../w107/shots; tail -3 where.log | cut -c1-330
