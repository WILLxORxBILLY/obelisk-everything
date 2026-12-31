#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d .moments.XXXXXXXX)
clean(){
    for f in "$d"/{bin,checks.log,ranks.tsv}; do
        if [[ -f "$f" ]]; then unlink "$f"; fi
    done
    rmdir "$d"
}
trap clean EXIT
rustfmt --check --edition 2021 moments.rs
rustc -O -C overflow-checks=yes --edition=2021 -Dwarnings moments.rs -o "$d/bin"
{
    "$d/bin"
    "$d/bin" encode 1 26:11
    "$d/bin" encode 2 12:3 35:3
    "$d/bin" encode 2 1:7 2:12 3:10
    "$d/bin" encode 2 1:1 2:2 3:3
    "$d/bin" decode 2 1000100000101010100000
    "$d/bin" dense 29 1:1 5:7 62:15
} > "$d/checks.log"
"$d/bin" table > "$d/ranks.tsv"
diff -u ranks.tsv "$d/ranks.tsv"
diff -u checks.log "$d/checks.log"
cat "$d/checks.log"
