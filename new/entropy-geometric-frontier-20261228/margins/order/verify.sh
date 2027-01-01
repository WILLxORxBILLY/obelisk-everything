#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d)
trap 'rm -rf -- "$t"' EXIT
sha256sum data.json loaders.json >"$t/hash"
python3 -I orders.py|diff -u orders.log -
python3 -I deploy.py|diff -u deploy.log -
sha256sum -c "$t/hash"
echo 'Opposite-pair census, scalar histogram, stock selection and physical-coordinate replay passed'
