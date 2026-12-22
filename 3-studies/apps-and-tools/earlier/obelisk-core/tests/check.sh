#!/bin/sh
set -eu
root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd -P)
cd "$root"
node tests/check.mjs
probe_work=$(mktemp -d)
trap 'rm -rf "$probe_work"' EXIT HUP INT TERM
probe_root=$(CDPATH='' cd -- "$probe_work" && pwd -P)
probe="$probe_root/sandbox-probe"
clang -Wall -Wextra -Werror tests/sandbox_probe.c -o "$probe"
/usr/bin/env -i PATH=/usr/bin:/bin LANG=C /usr/bin/sandbox-exec -f sandbox.sb -D "BIN=$probe" "$probe" "$probe_root/denied"
test ! -e "$probe_root/denied"
