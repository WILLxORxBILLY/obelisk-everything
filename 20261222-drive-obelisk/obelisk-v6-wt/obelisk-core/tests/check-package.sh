#!/bin/sh
set -eu
[ "$#" -eq 1 ] || { echo 'Supply the release ZIP.' >&2; exit 2; }
root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P)
archive=$(CDPATH='' cd -- "$(dirname -- "$1")" && pwd -P)/$(basename -- "$1")
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT HUP INT TERM
/usr/bin/unzip -q "$archive" -d "$stage"
dir="$stage/obelisk-core"
(
  cd "$dir"
  /usr/bin/shasum -a 256 -c SHA256SUMS >/dev/null
  ./configure.sh
  for name in compose quantum-memory dynamics projective force group-curvature; do
    ./obelisk run < "examples/$name.json" > "$stage/archive-$name.json"
    "$root/obelisk" run < "$root/examples/$name.json" > "$stage/source-$name.json"
    cmp "$stage/archive-$name.json" "$stage/source-$name.json"
  done
  ./tests/check.sh
)
echo 'Archive installs without a build and matches all six receipts.'
