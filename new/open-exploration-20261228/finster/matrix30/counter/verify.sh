#!/bin/sh
set -eu
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
(
  unset PYTHONOPTIMIZE
  python3 -B controls.py
  g++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all verify.cpp -o "$d/verify"
  "$d/verify"
  "$d/verify" ledger > "$d/tree"
  python3 -B tree.py "$d/tree"
  g++ -std=c++20 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all independent.cpp -lgmpxx -lgmp -o "$d/ind"
  "$d/ind" < "$d/tree"
  if printf "3" | "$d/ind" >/dev/null 2>&1; then exit 1; fi
  echo "Unsplit tangent impostor rejected"
  head -c -1 "$d/tree" > "$d/truncated"
  if python3 -B tree.py "$d/truncated" > /dev/null 2>&1;then exit 1;fi
  echo 'Truncated coverage rejected'
  lean -j1 Payment.lean
) > "$d/replay"
cat "$d/replay"
if [ -f verification.log ]; then cmp verification.log "$d/replay"; fi
