#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
for job in upper cubics quartic;do
    python3 -I "$job.py" | diff -u "$job.log" -
    echo "$job passed"
done
