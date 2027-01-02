#!/bin/bash
# compiles the program of run 84 and runs its parts side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w84" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c kr.c reader.lean < /dev/null 2>&1 | grep -A6 error | head -40
leanc -O3 kr.c -o readers.bin || exit 1
ulimit -s unlimited
timeout 55 ./readers.bin where > where.log 2>&1 &
timeout 55 ./readers.bin gap 8 10 12 > gap1.log 2>&1 &
timeout 80 ./readers.bin gap 14 > gap2.log 2>&1 &
wait
cat gap1.log gap2.log > gap.log
cat where.log gap.log
