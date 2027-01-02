#!/bin/bash
# edge links and face links: the proof, the count on real pasts, and the harm on the cut net, side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w84" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
awk -v f=most.txt -f put4.awk ../reader/Reader.lean > Reader4.lean
(bash lean1.sh Reader4.lean > lean4.log) &
awk -v f=kinds.txt '/^def main/{while((getline l<f)>0)print l} {print} /^  if args == \["where"\] then whereMain/{print "  else if args.head? == some \"kinds\" then kindsMain ((args.drop 1).filterMap String.toNat?)"}' ../reader/count.lean > count4.lean
cat ../w82/head.txt ../w82/netpart.txt weigh2.txt > edgeface.lean
ulimit -s unlimited
(lean -c k4.c count4.lean < /dev/null 2>&1 | grep -A6 error | head -20; leanc -O3 k4.c -o count4.bin && timeout 50 ./count4.bin kinds 8 10 12 14 > kinds.log) &
(lean -c k5.c edgeface.lean < /dev/null 2>&1 | grep -A6 error | head -20; leanc -O3 k5.c -o edgeface.bin && (time timeout 80 ./edgeface.bin) > edgeface.log 2>&1) &
wait
grep -v "depends on axioms: \[propext, Classical.choice, Quot.sound\]" lean4.log | head -40
tail -2 lean4.log
cat kinds.log edgeface.log
