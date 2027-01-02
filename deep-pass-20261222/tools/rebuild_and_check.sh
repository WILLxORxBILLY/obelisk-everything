#!/usr/bin/env bash
# Rebuild everything the deep pass's checks need, from a fresh checkout, and rerun every check.
# usage: deep-pass-20261222/tools/rebuild_and_check.sh SCRATCH [DRIVE_DIR]
#   SCRATCH    an empty folder outside the repo (needs about 7 GB for the unzipped archives)
#   DRIVE_DIR  optional: copies of the Drive files listed in ../DRIVE-SOURCES-FOR-QUOTES.tsv (zips unzipped into the
#              local folder named there). Without it, quotes from Drive files report "no-such-file".
# Requires pdftotext (poppler-utils) for the 9 PDF-page records of backfill_quotes_check.py; their layout line numbers
# were taken with pdftotext 24.02.0, and that check's log prints the version used.
# Reads the collected files only. Runs ./rejoin.sh (the one collection script allowed) and nothing else from the collection.
set -u
S=$(realpath -m "$1"); DRV=${2:-}
D=$(cd "$(dirname "$0")/.." && pwd); R=$(cd "$D/.." && pwd)
export PYTHONDONTWRITEBYTECODE=1
mkdir -p "$S/scan"
echo "== 1. rejoin split files"; (cd "$R" && ./rejoin.sh >/dev/null 2>&1 && echo ok || echo "rejoin reported a problem")
echo "== 2. unzip and index each top folder (skipped where already done)"
for top in "$R"/[1-7]-*/; do t=$(basename "$top"); if [ ! -s "$S/scan/$t/all.tsv" ]; then mkdir -p "$S/scan/$t"; python3 -I "$R/inventory-20261222/tools/scan.py" "$top" "$S/scan/$t"; fi; echo "  $t"; done
echo "== 3. quote index"; python3 -I "$D/tools/build_labels.py" "$R" "$S" ${DRV:+"$DRV"}
echo "== 4. quotes, word for word"
rm -rf "$S/claims"; mkdir -p "$S/claims"; cp "$D/claims/WRITE-UP.jsonl" "$S/claims/"; cat "$D"/open-questions/q*.jsonl > "$S/claims/open-questions.jsonl"
python3 -I "$D/tools/verify_quotes.py" "$S/labels.tsv" "$S/claims" "$S/quotes.csv" | tail -3
echo "== 4b. the Codex branch commits read by the Dec 31 fold-in (BACKFILL-20261231.md)"
(cd "$R" && git fetch -q --depth=1 origin $(grep -v "^#" "$D/backfill-20261231/PINNED-COMMITS.tsv" | cut -f2) 2>/dev/null && echo ok || echo "fetch failed: backfill_quotes_check will report unreadable sources")
export BACKFILL_SCAN_DIR="$S/scan" BACKFILL_DRIVE_DIR="${DRV:+$DRV/backfill-20261231}"
echo "== 5. every check script, compared with its stored log"
fail=0
for py in "$D"/tools/*_check.py; do
  log="${py%.py}.log"; [ -f "$log" ] || continue
  if python3 -I "$py" > "$S/$(basename "$log")" 2>&1 && diff -q "$S/$(basename "$log")" "$log" >/dev/null; then echo "  same   $(basename "$py")"; else echo "  DIFFER $(basename "$py")"; fail=1; fi
done
[ $fail = 0 ] && echo "all checks reproduce their logs" || echo "some checks differ from their logs: see $S"
