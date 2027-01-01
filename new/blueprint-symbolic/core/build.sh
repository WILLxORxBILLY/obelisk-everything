#!/usr/bin/env bash
set -euo pipefail
if [[ $# != 1 ]]; then echo 'usage: bash core/build.sh /path/to/output' >&2; exit 2; fi
dest=$1
[[ $dest == /* ]] || dest="$PWD/$dest"
cd "$(dirname "$0")"
sha256sum --quiet -c source.sha256
extra=$PWD
cd ../../blueprint-derive/core
sha256sum --quiet -c UPSTREAM.sha256
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$(dirname "$dest")"
case "$(uname -s)" in
  Linux) sed -e 's/^import Darwin$/import Glibc/' -e 's/Darwin\.read(/Glibc.read(/' upstream/Wire.swift > "$work/Wire.swift" ;;
  Darwin) cp upstream/Wire.swift "$work/Wire.swift" ;;
  *) echo 'Require Swift on Linux or Darwin' >&2; exit 2 ;;
esac
"${SWIFTC:-swiftc}" -swift-version 5 -O -module-cache-path "$work/cache" \
    -module-name ObeliskFinite -o "$dest" \
    "$work/Wire.swift" upstream/Sign.swift upstream/Finite.swift "$extra"/{ForceGraph,PhaseFold,main}.swift
