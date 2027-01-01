#!/usr/bin/env bash
set -euo pipefail
dest=${1:?Pass a path for the Swift executable}
[[ $dest == /* ]] || dest="$PWD/$dest"
cd "$(dirname "$0")"
sha256sum --quiet -c SHA256SUMS
scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
case "$(uname -s)" in
  Linux) sed -e 's/^import Darwin$/import Glibc/' -e 's/Darwin\.read(/Glibc.read(/' Wire.swift > "$scratch/Wire.swift" ;;
  Darwin) cp Wire.swift "$scratch/Wire.swift" ;;
  *) echo 'Require Swift on Linux or Darwin' >&2; exit 2 ;;
esac
"${SWIFTC:-swiftc}" -swift-version 5 -O -module-cache-path "$scratch/cache" \
    -module-name ObeliskFinite -o "$dest" "$scratch/Wire.swift" Sign.swift Finite.swift main.swift
