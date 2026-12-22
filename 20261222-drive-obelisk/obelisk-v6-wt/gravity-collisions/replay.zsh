#!/bin/zsh
set -eu
cd "${0:A:h}"
repo=${1:-/Users/will/Developer/obelisk-v6}
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
export LEAN_PATH="$scratch:$repo/.lake/build/lib/lean"
for lib in "$repo"/.lake/packages/*/.lake/build/lib/lean(N); do export LEAN_PATH="$LEAN_PATH:$lib"; done
leanbin="${LEAN_BIN:-$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean}"
"$leanbin" --version
shasum -a 256 -c protocol.sha256
shasum -a 256 -c clock-protocol.sha256
for m in Port Micro Collision Readers Meter; do
  src=.
  if [[ $m == Port ]]; then src=upstream; fi
  "$leanbin" -j2 -DwarningAsError=true -R "$src" -o "$scratch/$m.olean" "$src/$m.lean" > "$scratch/$m.log" 2>&1 || { cat "$scratch/$m.log"; exit 1; }
  diff -u "$m.log" "$scratch/$m.log"
  if grep -q 'sorryAx' "$scratch/$m.log"; then exit 1; fi
  echo "$m passed"
done
python3 -B -W error experiment.py > "$scratch/measurements.json"
cmp "$scratch/measurements.json" measurements.json
echo 'Measured symbols match the stored data.'
for f in verify.py clock.py followup.py exchange.py; do
  echo "Checking $f"
  python3 -B -W error "$f"
done
echo "Replay passed."
