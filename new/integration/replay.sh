#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
base=d92abba426b55635cc47e15e88d22c280556e9bf
tmp=$(mktemp -d)
export LEAN_PATH=$tmp
lean --version
rustc --version
cargo --version
python3 --version
while read -r mod path sha; do
  stem=${mod//.//}
  mkdir -p "$tmp/$(dirname "$stem")"
  git show "$base:$path" > "$tmp/$stem.lean"
  (cd "$tmp"
   echo "$sha  $stem.lean" | sha256sum -c -
   lean -j2 -o "$stem.olean" "$stem.lean")
done < cert/modules.txt
echo '20 modules built, exit 0'
rust=1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
core=obl-20261223/obl/obelisk-core-stand-in
for path in $(git ls-tree --full-tree -r --name-only "$base" "$rust" "$core"); do
  case "$path" in
    "$rust"/*) dst=w/fundamental/rust/${path#"$rust"/} ;;
    "$core"/*) dst=obelisk-v8/rust/crates/obelisk-core/${path#"$core"/} ;;
  esac
  mkdir -p "$tmp/$(dirname "$dst")"
  git show "$base:$path" > "$tmp/$dst"
  (cd "$tmp" && sha256sum "$dst")
done
(cd "$tmp/w/fundamental/rust" && cargo build --locked)
export B="$tmp/w/fundamental/rust/target/debug/obelisk-lang"
python3 native.py
python3 -B -c 'from native import replay, Path; replay(Path("Activation.obl"))'
"$B" run Matrix.obl > "$tmp/Matrix.json"
if [[ ${1:-} == --record ]]; then cp "$tmp/Matrix.json" cert/; fi
cmp "$tmp/Matrix.json" cert/Matrix.json
status=0
"$B" certify Matrix.obl "$tmp/Raw.lean" >"$tmp/raw.log" 2>&1 || status=$?
echo "raw certify exit $status"
cat "$tmp/raw.log"
test "$status" = 2
grep -q "unknown module prefix 'StandardComplexity'" "$tmp/raw.log"
test "$(grep -c StandardComplexity "$tmp/Raw.lean")" = 1
sed '/^import StandardComplexity$/d' "$tmp/Raw.lean" > "$tmp/Adapted.lean"
if [[ ${1:-} == --record ]]; then
  cp "$tmp/Raw.lean" cert/raw/Matrix.lean
  cp "$tmp/Adapted.lean" cert/adapted/Matrix.lean
fi
cmp "$tmp/Raw.lean" cert/raw/Matrix.lean
cmp "$tmp/Adapted.lean" cert/adapted/Matrix.lean
test "$(grep -c '^theorem j_' "$tmp/Adapted.lean")" = 40
if grep -nE '\b(sorry|admit|native_decide|axiom)\b' "$tmp/Adapted.lean"; then exit 1; fi
(cd "$tmp"; lean -j2 -DwarningAsError=true -DmaxRecDepth=100000 -DmaxHeartbeats=4000000 Adapted.lean | tee adapted.log)
if grep -F sorryAx "$tmp/adapted.log"; then exit 1; fi
echo "adapted Lean exit 0"
