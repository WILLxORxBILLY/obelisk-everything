#!/bin/sh
# Called by verify.sh with second argument search. Regenerate the stored ledgers.
set -eu
w=$1
sh "$w/wide/build" "$w/run" "$w/wide/run.cpp"
sh "$w/final/build" "$w/finish" "$w/final/run.cpp"
cp ../../frontier24/lower/ledger/open.txt "$w/seed"
(cd "$w"
./run tensors 1 0 10000 first.bin 9 <seed >first.log || test $? -eq 1
awk '$4==0{print $1}' first.log | sort -nr | head -351 >third.ids
./run tensors 1 0 110000 third.bin 9 <third.ids >third.log || test $? -eq 1
awk '$4==0&&$2>=600{print $1}' third.log|sort >high.ids
./run tensors 1 0 1500000 high.bin 9 <high.ids >high.log
(awk '$4==0{print $1}' first.log|sort -n|head -15
 awk '$4==0&&$2<600{print $1}' third.log)|sort -n|tail -n +4 >improve.ids
./run tensors 1 0 300000 improve.bin 11 <improve.ids >improve.log
printf '8742\n8743\n9464\n'| OMP_NUM_THREADS=1 ./finish tensors 1 0 40000 final.bin 12 >final.log)
python3 -B pack.py "$w" "$w" >"$w/pack.log"
cmp "$w/final.log" last.csv;cmp "$w/final.bin" last.trees
for f in ledger.zst roots.csv pack.log;do cmp "$w/$f" "$f";done
cat "$w/pack.log"
