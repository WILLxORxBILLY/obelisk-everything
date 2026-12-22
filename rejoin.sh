#!/usr/bin/env bash
# Rebuild files stored in pieces (<file>.parts) and check each one.
cd "$(dirname "$0")" || exit 1
sum() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -c1-64; }
bad=0
while IFS= read -r -d '' d; do
  f="${d%.parts}"
  [ -e "$f" ] || cat "$d"/part-* > "$f"
  if [ "$(sum "$f")" = "$(cut -c1-64 "$d/SHA256")" ]; then echo "ok   $f"; else echo "BAD  $f"; bad=1; fi
done < <(find . -type d -name '*.parts' -not -path './.git/*' -print0)
exit $bad
