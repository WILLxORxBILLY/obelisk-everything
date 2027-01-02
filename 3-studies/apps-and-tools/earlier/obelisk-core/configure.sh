#!/bin/sh
set -eu
umask 077
root=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
cd "$root"
[ ! -L .mcp.json ] || { echo 'MCP configuration is a symlink.' >&2; exit 2; }
stage=$(mktemp "$root/.mcp-XXXXXXXX")
trap 'rm -f "$stage"' EXIT HUP INT TERM
(
  cd bin
  /usr/bin/shasum -a 256 -c obelisk-core.sha256 >/dev/null
) || { echo 'Obelisk executable checksum failed.' >&2; exit 2; }
bin/obelisk-core config "$root/obelisk" > "$stage"
chmod 600 "$stage"
mv -f "$stage" .mcp.json
