#!/bin/sh
# Run in new/hidden-return. Nothing under the historical paths is built in place.
set -eu
here=$PWD
repo=$(cd ../.. && pwd)
d=$1
mkdir -p "$d/work/fund" "$d/obelisk-v8/rust/crates" "$d/lean"
cd "$repo"
if [ -d "$here/inputs" ]; then cd "$here/inputs"; else
test "$(git rev-parse HEAD:1-obl-language)" = "$(git rev-parse d92abba426b55635cc47e15e88d22c280556e9bf:1-obl-language)"
fi
sha256sum --check "$here/checks/engine.sha256"
cp -R 1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust "$d/work/fund/"
cp -R obl-20261223/obl/obelisk-core-stand-in "$d/obelisk-v8/rust/crates/obelisk-core"
(cd "$d/work/fund/rust" && cargo build --locked)
export LEAN_PATH="$d/lean"
while read -r mod src hash; do
  printf '%s  %s\n' "$hash" "$src" | sha256sum -c -
  file=$(echo "$mod" | tr . /)
  mkdir -p "$d/lean/$(dirname "$file")"
  cp "$src" "$d/lean/$file.lean"
  (cd "$d/lean" && lean -o "$file.olean" "$file.lean")
done < "$here/checks/modules.txt"
bp=47b952b34bb8bb76587f680889c86c455485909c
if [ -d "$here/inputs" ]; then
  cp "$here/inputs/Joint.lean" "$here/inputs/Checkpoint.lean" "$d/lean/"
else
git show "$bp:new/blueprint-dec21/lean/Joint.lean" > "$d/lean/Joint.lean"
git show "$bp:new/blueprint-width/lean/Checkpoint.lean" > "$d/lean/Checkpoint.lean"
fi
cd "$d/lean"
echo 'a18b833696d5a5629e42fa4b91e8a66354c16743727e203a5ec93091c1373922  Joint.lean
40539cf5c4fcaa04169a0c4917e6a1b39183c9045bae73b1381b8879218bdbb7  Checkpoint.lean' | sha256sum -c -
for m in Joint Checkpoint; do lean -DwarningAsError=true -o "$m.olean" "$m.lean"; done
