#!/usr/bin/env bash
set -eu
here=$(cd "$(dirname "$0")" && pwd)
cd "${OBELISK_REPO:-$here/../../obelisk-v6}"
export LEAN_PATH="$PWD/.lake/build/lib/lean"
lean -j2 -DwarningAsError=true "$here/${1:-Orbit.lean}"
