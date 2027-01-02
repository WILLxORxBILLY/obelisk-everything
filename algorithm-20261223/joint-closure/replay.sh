#!/usr/bin/env bash
# Full replay of the literal comparator lane (my code, Jan 1 2027). Writes nothing in the repository.
set -euo pipefail
cd "$(dirname "$0")"
fail=0
for s in cover_replay native_comparator battery r19_tape enum5_check enum6_check b20_checks quantum_frontier pfaffian_sign universality compile_cost native_charts native_radical counts_boundary peer_checks ledger_check plates atlas; do
  if python3 -I "$s.py" | diff -u "$s.log" - > /dev/null; then echo "SAME    $s.py"; else echo "CHANGED $s.py"; fail=1; fi
done
if node render_check.js | diff -u render_check.log - > /dev/null; then echo "SAME    render_check.js"; else echo "CHANGED render_check.js"; fail=1; fi
if command -v lean >/dev/null || [ -x "$HOME/.elan/bin/lean" ]; then
  LEAN=$(command -v lean || echo "$HOME/.elan/bin/lean")
  if (cd ../checks/lean && "$LEAN" Chain.lean) | diff -u ../checks/lean/Chain.log - > /dev/null; then echo "SAME    Chain.lean (rows 1 to 107)"; else echo "CHANGED Chain.lean"; fail=1; fi
fi
sha256sum -c --quiet SHA256SUMS && echo "SAME    SHA256SUMS"
[ $fail = 0 ] && echo "ALL SAME" || { echo "SOME CHECKS CHANGED"; exit 1; }
