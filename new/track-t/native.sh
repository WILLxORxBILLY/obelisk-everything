#!/bin/sh
# Usage: sh native.sh /path/to/obelisk-everything /empty/build/directory
set -eu
repo=$(cd "$1" && pwd)
mkdir -p "$2"
target=$(cd "$2" && pwd)
base=a25691d80cf4c57c65c226ab09d0766fe9bf9c2c
src=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
shim=obl-20261223/obl/obelisk-core-stand-in
mkdir "$target/src"
if [ -d snapshot/everything ]; then
    cp -R snapshot/everything/. "$target/src/"
else
git -C "$repo" ls-tree -r --name-only "$base" -- "$src" "$shim" > "$target/list"
while read -r file
do
    mkdir -p "$target/src/$(dirname "$file")"
    git -C "$repo" show "$base:$file" > "$target/src/$file"
done < "$target/list"
fi
mkdir -p "$target/obelisk-v8/rust/crates" "$target/a/b"
cp -R "$target/src/$shim" "$target/obelisk-v8/rust/crates/obelisk-core"
cp -R "$target/src/$src" "$target/a/b/rust"
(cd "$target/a/b/rust" && cargo build)
mkdir -p "$target/exchange" "$target/passive"
for m in faces joint exchange/switch passive/line passive/prime passive/lastbits passive/pulse passive/boundary passive/digits passive/reveal passive/fold passive/trace_pair
do
    "$target/a/b/rust/target/debug/obelisk-lang" run "$m.obl" > "$target/$m.json"
    cmp "$target/$m.json" "$m.json"
    python3 -c 'import json,sys; j=json.load(open(sys.argv[1]))["payload"]["result"]; assert j["all_satisfied"]; print(sys.argv[1],len(j["judgments"]),"satisfied")' "$m.json"
done
