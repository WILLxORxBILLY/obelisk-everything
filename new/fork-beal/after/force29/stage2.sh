#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
g++ -Wall -Wextra -Werror -std=c++17 -O3 fibres.cpp -o "$t/search"
python3 -IB -c "import json;print(*json.load(open('core.json'))['keys'])" >"$t/keys"
for k in 1 2;do "$t/search" "$k" <"$t/keys" >"$t/$k";done
python3 -IB sections.py "$t/1" "$t/2"
