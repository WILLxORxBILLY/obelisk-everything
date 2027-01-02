#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"/..
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
unzip -q output/Obeliskal-Reader.zip -d "$stage"
cd "$stage"/Obeliskal-Reader
shasum -a 256 -c SHA256SUMS > "$stage"/files.log
echo "Reader SHA checks passed for $(wc -l < "$stage"/files.log | tr -d ' ') files."
for f in checks/*/SHA256SUMS;do
 (cd "$(dirname "$f")" && shasum -a 256 -c SHA256SUMS >/dev/null)
done
python3 checks/base_cases.py
python3 checks/cases.py
python3 checks/edition.py
python3 checks/statement_audit.py
shasum -a 256 -c SHA256SUMS > "$stage"/comparison.log
echo 'PASS. The archive survived extraction and all regenerated check outputs are identical.'
