#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
out=$1
dir=$(mktemp -d "${TMPDIR:-$PWD}/core.XXXXXXXX")
for src in Sign Wire Finite;do
 git show "5916a44cee81ec9ebc35de7abfbc3126b5c01e90:3-studies/apps-and-tools/earlier/obelisk-core/Sources/$src.swift" >"$dir/$src.swift"
done
if [ "$(uname -s)" = Linux ];then
 sed -i 's/^import Darwin$/import Glibc/;s/Darwin.read/Glibc.read/' "$dir/Wire.swift"
fi
swiftc -O "$dir"/{Sign,Wire,Finite}.swift main.swift -o "$out"
