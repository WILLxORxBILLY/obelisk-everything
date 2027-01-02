#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH="$M/.lake/build/lib/lean"
for lib in "$M"/.lake/packages/*/.lake/build/lib/lean;do export LEAN_PATH="$LEAN_PATH:$lib";done
lean -j2 -DwarningAsError=true Pack.lean |diff -u Pack.log -
! grep -E 'sorry|admit|unsafe|native_decide|^axiom' Pack.lean Pack.log
test "$(grep -c "^'Obelisk.Pack." Pack.log)" = 9
echo 'PASS nine Lean declarations on the search, packing, cubic identities and numerical implication'
