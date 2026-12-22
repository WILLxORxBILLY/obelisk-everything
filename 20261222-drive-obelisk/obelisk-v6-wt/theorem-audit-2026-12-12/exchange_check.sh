#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
f="${1:-$here/../forcing}"
cd "${2:-$HOME/Developer/obelisk-v6}"
export LEAN_PATH="$f/consequences:$f/axiom:$f/universal:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
lean -j1 -DwarningAsError=true --root="$here" "$here/exchange_colour.lean"
