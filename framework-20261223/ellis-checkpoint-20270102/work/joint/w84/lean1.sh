#!/bin/bash
# compiles one Lean file of run 84 against the files of runs 81 and 83: lean1.sh Reader.lean
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w84" || exit 1
mkdir -p lo
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
LEAN_PATH="$(cd "$S/lean/mathlib" && lake env printenv LEAN_PATH | sed "s#\./\./#$S/lean/mathlib/#g"):$S/joint/w84/lo"
export LEAN_PATH
if [ ! -f lo/Ways.olean ]; then cp "$S/joint/w83/lo/Ways.olean" lo/; fi
if [ ! -f Past.lean ]; then cp "$S/joint/twins/Past.lean" .; fi
if [ ! -f lo/Past.olean ]; then lean -o lo/Past.olean Past.lean < /dev/null > /dev/null; fi
timeout 90 lean "$1" < /dev/null 2>&1 | cut -c1-700
