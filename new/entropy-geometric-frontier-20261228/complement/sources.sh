#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
study=new/entropy-geometric-frontier-20261228
joint=new/joint-acquisition-frontier
pin(){
    local ref path
    ref=$(git rev-parse "$1^{commit}")
    shift
    for path; do
        printf '%s:%s ' "$ref" "$path"
        git show "$ref:$path" |sha256sum|cut -d' ' -f1
    done
}
{
cat ../margins/pins.txt
pin 2927c299 "$study"/margins/{README.md,Moments.md,Attachment.md,order/Order.md,order/data.json,panel.json} "$study"/{Geometry.md,history/README.md,native/README.md,marked/packet.csv,cycle/native/words.json}
pin 2927c299 1-obl-language/20261222-repo-obelisk-obl-foundations/{fundamental-9d56c052/DICTIONARY.md,sources/spec/{D{1..7},F{1..22}}/text.md}
pin 6a7d75ae "$joint"/COVARIANT-CONTINUATION-MEMORY-20270101.md
pin 562874d6 "$joint"/TEMPORAL-F09-HIDDEN-MEMORY-20270101.md
pin 37279a4b algorithm-20261223/ALGORITHM.md
} |LC_ALL=C sort -u
