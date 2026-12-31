#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
deps="$(dirname "$(realpath "$1")")/deps"
libs=("$deps"/libobelisk_fundamental-*.rlib)
test "${#libs[@]}" = 1
rustc --edition=2021 -Dwarnings -O host.rs -L dependency="$deps" --extern "obelisk_fundamental=${libs[0]}" -o "$2"
