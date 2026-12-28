#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
B="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0"
repo="${V6:-$HOME/Developer/obelisk-v6}"
export PATH="$B/bin:$PATH" LEAN_SYSROOT="$B"
export LEAN_PATH="$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git -C "$repo" rev-parse HEAD
lean --version
for m in ObeliskV6 Obelisk; do
 date -u
 shasum -a 256 "$repo/.lake/build/lib/lean/$m.olean"
 leanchecker -v --fresh "$m"
 echo "Fresh replay completed for $m"
done
date -u
