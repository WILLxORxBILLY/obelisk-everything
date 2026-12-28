#!/bin/sh
set -eu
umask 077
root=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
cd "$root"
mkdir -p bin
stage=$(mktemp -d "$root/bin/.build-XXXXXXXX")
trap 'rm -rf "$stage"' EXIT HUP INT TERM
/usr/bin/swiftc -O -whole-module-optimization -warnings-as-errors   -target arm64-apple-macosx15.0 -module-name ObeliskCore Sources/*.swift -o "$stage/obelisk-core"
chmod 700 "$stage/obelisk-core"
(
  cd "$stage"
  /usr/bin/shasum -a 256 obelisk-core > obelisk-core.sha256
)
mv -f "$stage/obelisk-core" bin/obelisk-core
mv -f "$stage/obelisk-core.sha256" bin/obelisk-core.sha256
