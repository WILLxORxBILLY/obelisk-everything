#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
root=${1:-"$PWD/../../obelisk-v6"}
input="$PWD/input"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp"
files=(Terms Identity Origin)
if [[ "$root" == "--portable" ]]; then
  files+=(Native)
  sed 's/^import ObeliskV6.Bridges.RefinementTable$/import Native/' Expose.lean > "$tmp/Expose.lean"
  echo "Portable replay with extracted comparison definitions"
else
  export LEAN_PATH="$tmp:$root/.lake/build/lib/lean"
  git -C "$root" rev-parse HEAD
  for f in Terms Identity Origin; do cmp "input/$f.lean" "../shared-probe/input/$f.lean"; done
  grep -E '^(abbrev|def) ' input/Native.lean | while read -r line; do
    grep -Fqx "$line" "$root/core/ObeliskV6/Cocycles/Z2xZ2.lean" "$root/core/ObeliskV6/Bridges/RefinementTable.lean"
  done
fi
lean --version
files+=(Expose Reuse Menus)
for f in "${files[@]}"; do
  src="$input"
  if [[ "$f" == Expose || "$f" == Reuse || "$f" == Menus ]]; then src="$PWD"; fi
  if [[ "$root" == "--portable" && "$f" == Expose ]]; then src="$tmp"; fi
  lean -j2 -DwarningAsError=true --root="$src" -o "$tmp/$f.olean" "$src/$f.lean" | tee "$tmp/$f.log"
  if grep -q sorryAx "$tmp/$f.log"; then exit 1; fi
done
python3 -B -W error verify.py > "$tmp/verify.log"
diff -u verify.log "$tmp/verify.log"
python3 -B -W error menus.py > "$tmp/menus.log"
diff -u menus.log "$tmp/menus.log"
python3 -B -W error pooling/check.py > "$tmp/pool.log"
diff -u pooling/checks.txt "$tmp/pool.log"
echo "PASS: Lean modules and finite controls."
