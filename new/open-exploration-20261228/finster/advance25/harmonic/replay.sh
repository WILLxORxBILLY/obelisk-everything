#!/bin/sh
set -eu
cd "$(dirname "$0")"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
python3 -B certify.py "$scratch/bias.csv" > "$scratch/certify.log"
cmp certify.log "$scratch/certify.log"
cmp bias.csv "$scratch/bias.csv"
python3 -B audit.py > "$scratch/audit.log"
cmp audit.log "$scratch/audit.log"
lean -j1 Harmonic.lean > "$scratch/lean.log"
cmp lean.log "$scratch/lean.log"
printf '%s\n' 'harmonic controls, exact atlas and formal scalar checks passed'
