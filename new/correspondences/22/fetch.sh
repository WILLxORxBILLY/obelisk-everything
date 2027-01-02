#!/usr/bin/env bash
set -euo pipefail
out=${1:?fresh output path}
mkdir "$out"
for key in 51052 50749 47540; do
    curl -fsSL "https://arxiv.org/pdf/2612.${key}v1" -o "$out/$key.pdf"
    curl -fsSL "https://arxiv.org/src/2612.${key}v1" -o "$out/$key.src"
done
for key in 1004.3791v2 1301.7355v3 2002.04703v2; do
    curl -fsSL "https://arxiv.org/pdf/$key" -o "$out/${key%v*}.prior"
done
python -IB sources.py "$out"
