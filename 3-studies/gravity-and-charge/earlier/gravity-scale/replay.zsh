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
shasum -a 256 -c plan.sha256
shasum -a 256 -c split-plan.sha256
shasum -a 256 -c ray-plan.sha256
for mod in Partner Budget Lag Boost Split Ray; do
    "$leanbin" -j2 -DwarningAsError=true -R . "$mod.lean" > "$scratch/$mod.log" 2>&1 || { cat "$scratch/$mod.log"; exit 1; }
    diff -u "$mod.log" "$scratch/$mod.log"
    if grep -q 'sorryAx' "$scratch/$mod.log"; then exit 1; fi
    echo "$mod passed"
done
for f in probe scale carry rivals split ray; do
  echo "Testing $f"
  python3 -B -W error "$f.py"
done
echo "All checks passed."

