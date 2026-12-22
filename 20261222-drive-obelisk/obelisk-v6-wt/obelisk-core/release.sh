#!/bin/sh
set -eu
umask 077
root=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT HUP INT TERM
cd "$root"
(
  printf '%s\n' README.md PROVENANCE.md CLAUDE.md obelisk sandbox.sb \
    start-claude 'Open Obelisk.command' configure.sh build.sh release.sh \
    bin/obelisk-core bin/obelisk-core.sha256
  find Sources -type f -name '*.swift'
  find proofs -type f -name '*.lean'
  find examples -type f -name '*.json'
  find tests -type f \( -name '*.mjs' -o -name '*.c' -o -name '*.sh' \)
) | LC_ALL=C sort > "$stage/list"
while IFS= read -r file; do
  [ -f "$file" ] && [ ! -L "$file" ]
  /usr/bin/shasum -a 256 "$file"
done < "$stage/list" > "$stage/SHA256SUMS"
mv -f "$stage/SHA256SUMS" SHA256SUMS
printf '%s\n' SHA256SUMS >> "$stage/list"
name=Obelisk-Core-1.0.0-arm64.zip
(
  cd "$root/.."
  sed 's|^|obelisk-core/|' "$stage/list" | /usr/bin/zip -X -q "$stage/$name" -@
)
/usr/bin/unzip -tq "$stage/$name"
mv -f "$stage/$name" "$root/../$name"
cd "$root/.."
/usr/bin/shasum -a 256 "$name" > "$name.sha256"
