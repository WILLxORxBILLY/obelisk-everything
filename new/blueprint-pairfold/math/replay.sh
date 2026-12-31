#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d .check.XXXXXX)
cleanup() {
    for p in "$d/trial" "$d/checks.log"; do
        if [[ -f "$p" ]]; then unlink "$p"; fi
    done
    rmdir "$d"
}
trap cleanup EXIT
rustfmt --edition 2021 --check decoder.rs
rustc --edition 2021 -O -Dwarnings -C overflow-checks=yes decoder.rs -o "$d/trial"
"$d/trial" > "$d/checks.log"
diff -u checks.log "$d/checks.log"
cat "$d/checks.log"
