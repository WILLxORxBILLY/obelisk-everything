#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$here/../../chatgpt-intake"}"
build=$(mktemp -d "${TMPDIR:-/tmp}/obelisk-choice.XXXXXX")
cleanup() {
  for f in "$build"/*.olean "$build"/*.log "$build"/*.olean.* "$build"/*.ir; do
    if [[ -f "$f" ]]; then rm "$f"; fi
  done
  rmdir "$build"
}
trap cleanup EXIT
export LEAN_PATH="$build:$PWD/.lake/build/lib/lean"
lean --version
git rev-parse HEAD
shasum -a 256 -c scripts/primitives.sha256
for name in Choice Incidence; do
  src="$here/$name.lean"
  shasum -a 256 "$src" | sed "s|$here/||"
  lean -j2 --root="$here" -DwarningAsError=true -o "$build/$name.olean" "$src" | tee "$build/$name.log"
  if grep -Eq 'sorryAx|admit|native_decide|Lean.ofReduceBool' "$build/$name.log"; then exit 1; fi
done
echo 'Both files passed.'
