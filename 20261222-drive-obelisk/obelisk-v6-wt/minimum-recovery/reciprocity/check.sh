#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo="${1:-$here/../../../obelisk-v6}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
modules=(../recursive-otherness/Terms ../identity/Identity ../origin/Origin ../origin/Span ../origin/Anchors ../origin/Parity Dual Symmetry Split Clique)
export LEAN_PATH="$work"
if [[ "$repo" = "--portable" ]]; then
  cd "$here"
  echo 'Portable algebra check. RepoBridge is excluded.'
else
  cd "$repo"
  git rev-parse HEAD
  export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
  modules+=(RepoBridge)
fi
lean --version
for src in "${modules[@]}"; do
  dir=$(cd "$here/$(dirname "$src")" && pwd)
  name=$(basename "$src")
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
python3 -B "$here/verify.py" > "$work/verify.log"
diff -u "$here/verify.log" "$work/verify.log"
echo "Passed ${#modules[@]} Lean modules and the finite deletion audit."
