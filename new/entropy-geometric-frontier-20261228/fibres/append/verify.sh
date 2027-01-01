#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
ref=986a078bcdcce356377cf79030f1ba26130b0a1c:new/joint-acquisition-frontier
t=$(mktemp -d)
trap 'rm -rf -- "$t"' EXIT
sha256sum data.json peer.cjs peer.json >"$t/digests"
node peer.cjs |python3 -I -c '
import json,sys
a=json.JSONDecoder()
s=sys.stdin.read().strip();r,i=a.raw_decode(s)
assert dict(rank=r,defect=json.loads(s[i:]))==json.load(open("peer.json"))'
python3 -I append.py|diff -u append.log -
if [[ "${1:-}" == --full ]];then
    git show "$ref/forward-backward-rank.cjs" |cmp - peer.cjs
    git show "$ref/forward-backward-rank-replay.json" |cmp - peer.json
    while read -r f h;do git show "$f"|sha256sum|grep -q "^$h ";done <pins.txt
fi
sha256sum -c "$t/digests"
