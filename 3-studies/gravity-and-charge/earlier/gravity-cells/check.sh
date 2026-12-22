#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="${1:-$here/../chatgpt-intake}"
cd "$repo"
scratch="$(mktemp -d)"
trap 'rm -rf -- "$scratch"' EXIT
export LEAN_PATH="$scratch:$(lake env printenv LEAN_PATH)"
lean --version
for m in Attenuation Selection Consensus Join Incidence Port Moments; do
  stem="$(printf '%s' "$m" | tr '[:upper:]' '[:lower:]')"
  lean -DwarningAsError=true -R "$here" -o "$scratch/$m.olean" "$here/$m.lean" > "$scratch/$stem.log" 2>&1 || { cat "$scratch/$stem.log"; exit 1; }
  diff -u "$here/$stem.log" "$scratch/$stem.log"
  printf '%s passed, %s reports\n' "$m" "$(grep -c 'depends on axioms' "$scratch/$stem.log")"
done
cd "$here"
python3 -B -W error replay.py > "$scratch/test.log"
diff -u evidence/stdout.txt "$scratch/test.log"
cat "$scratch/test.log"

python3 -B -W error charge.py > "$scratch/charged.log"
diff -u charge.log "$scratch/charged.log"
cat "$scratch/charged.log"
