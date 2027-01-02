#!/usr/bin/env bash
# Extract immutable inputs to a disposable directory. Never compile in the archive.
set -euo pipefail
cd "$(dirname "$0")"
out=${1:?supply an empty directory}
mkdir -p "$out"
test -z "$(ls -A "$out")"
base=d92abba426b55635cc47e15e88d22c280556e9bf
paid=8847a908134504cc344090387808b05e0b66a45e
entropy=b2ce4e5c006902f338033fc750ee528e099b872b
git -C ../.. archive "$paid:new/observable-act/Atlas/src/engine" | tar -xf - -C "$out"
src=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
test "$(git rev-parse "$base:$src/src")" = "$(git rev-parse "$paid:new/observable-act/Atlas/src/engine/w/fundamental/rust/src")"
for f in hosts evaluate; do
 git show "$base:2-core-and-proofs/20261222-repo-obelisk-v6/engine/arena/$f.py" > "$out/$f.py"
done
for f in antipode transfer; do git show "$paid:new/paid-return/$f.py" > "$out/$f.py"; done
git show "$entropy:new/entropy-geometric-frontier-20261228/floor48/rail.py" > "$out/rail.py"
(cd "$out"; find . -type f -print0 | sort -z | xargs -0 sha256sum)
