#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=${1:-"$here/../chatgpt-intake"}
cd "$repo"
repo=$PWD
build=$(mktemp -d "${TMPDIR:-/tmp}/obelisk-one-law.XXXXXX")
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$repo/.lake/build/lib/lean"
for path in "$repo"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$path"
done
lean --version
git rev-parse HEAD
for name in Other Gram Scalar Words Counts; do
  src="$here/$name.lean"
  shasum -a 256 "$src" | sed "s|$here/||"
  lean -j2 --root="$here" -DwarningAsError=true -o "$build/$name.olean" "$src" | tee "$build/$name.log"
  if grep -Eq 'sorryAx|admit|native_decide|Lean.ofReduceBool' "$build/$name.log"; then
    exit 1
  fi
done
printf '%s\n' 'All five files passed.'
