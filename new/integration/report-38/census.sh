#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
c++ -std=c++17 -Werror -Wall -Wextra -O3 -march=native circuit.cpp -o "$work/census"
pids=()
for j in 0 1 2 3;do
 "$work/census" "$j" 4 >"$work/log$j" &
 pids+=("$!")
done
for p in "${pids[@]}";do wait "$p";done
python3 -B sieve.py "$work/census" "$work"/log? "$@"
