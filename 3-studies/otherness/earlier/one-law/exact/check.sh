#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$here/../../chatgpt-intake"}"
repo=$PWD
build=$(mktemp -d "${TMPDIR:-/tmp}/obelisk-exact.XXXXXX")
cleanup() {
  for file in "$build"/*.olean "$build"/*.log "$build"/*.olean.* "$build"/*.ir; do
    if [[ -f "$file" ]]; then rm "$file"; fi
  done
  rmdir "$build"
}
trap cleanup EXIT
export LEAN_PATH="$build:$repo/.lake/build/lib/lean"
for path in "$repo"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$path"
done
lean --version
git rev-parse HEAD
shasum -a 256 -c scripts/primitives.sha256
for name in Setpoints Graded Join Partial Arrow; do
  src="$here/$name.lean"
  shasum -a 256 "$src" | sed "s|$here/||"
  lean -j2 --root="$here" -DwarningAsError=true -o "$build/$name.olean" "$src" | tee "$build/$name.log"
  if grep -Eq 'sorryAx|admit|native_decide|Lean.ofReduceBool' "$build/$name.log"; then exit 1; fi
done
echo 'All five files passed.'
