#!/bin/bash
# fixes the program, makes all logs, runs the native file, builds the page and the plate of run 86
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w86" || exit 1
mkdir -p shots
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
perl -0p fix2.pl grain2.lean > layers.lean || exit 1
ulimit -s unlimited
lean -c kg.c layers.lean < /dev/null 2>&1 | grep -A6 error | head -20
leanc -O3 kg.c -o layers.bin || exit 1
(./layers.bin test 3 3 12 30; ./layers.bin test 3 3 16 4) > t3.log &
(./layers.bin test 1 20 12 30; ./layers.bin test 1 20 16 4) > t1.log &
(./layers.bin ends 1 5; ./layers.bin ends 3 3) > ends.log &
(./layers.bin count > count.log; ./layers.bin law > law.log) &
wait
cd "$S/joint/grain" || exit 1
cp ../w86/Grain.lean Grain.lean; cp ../w86/layers.lean layers.lean; cp ../w86/small.lean small.lean
cat ../w86/t3.log ../w86/t1.log > test.log
cp ../w86/ends.log ../w86/count.log ../w86/law.log ../w86/small.log .
OBL="$S/oblbuild/rust/target/release/obelisk-lang"
awk -f grain_obl.awk > G13.obl
"$OBL" run G13.obl 2> ../w86/obl.err | grep -o '"all_satisfied": *[a-z]*'
head -3 ../w86/obl.err
for k in 1 2 3 4 5; do
  awk -v k="$k" '/^(prove|refute) /{c++; if(c==k){ if($1=="prove") sub(/^prove/,"refute"); else sub(/^refute/,"prove")}} {print}' G13.obl > ../w86/flip.obl
  "$OBL" run ../w86/flip.obl 2>/dev/null | grep -o '"satisfied": *false' | wc -l
done | tr '\n' ' '
echo
NODE_PATH="$(npm root -g)"; export NODE_PATH
node page.mjs && node check_page.mjs "$S/joint/w86/shots"
sed 's/PLATE-16-place/PLATE-17-grain/' ../w85/plates.mjs > ../w86/plates.mjs
node ../w86/plates.mjs "$PWD" "$S/joint/w86/shots"
grep "depth [123]," test.log | cut -c1-330
