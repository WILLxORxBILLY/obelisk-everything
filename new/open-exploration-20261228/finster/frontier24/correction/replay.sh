#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ "$#" -eq 1 ]; then
    python3 -B witness.py < "$1"
else
    git show f25b2af838cbf6afed3f037d5a496e9ae735558f:finster-20261230/fourteen/kernel_23_200.json | python3 -B witness.py
fi
