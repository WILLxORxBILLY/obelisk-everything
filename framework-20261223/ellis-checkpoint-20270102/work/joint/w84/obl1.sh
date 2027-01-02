#!/bin/bash
# makes and runs G11.obl, then turns each judgment round alone
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w84" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f reader_obl.awk > G11.obl
"$OBL" run G11.obl > obl.json 2> obl.err
head -5 obl.err
grep -o '"all_satisfied": *[a-z]*' obl.json
n=$(grep -cE '^(prove|refute) ' G11.obl)
echo "$n judgments"
for k in $(seq 1 "$n"); do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G11.obl > flip.obl
  "$OBL" run flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
