#!/bin/bash
set -eu -o pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
trap 'rm -r "$d"' EXIT
a=$PWD/peers/new/observer-composition/releases
z=$PWD/peers/new/relational-origin
python3 "$a/audit-b635dadc.py" "$PWD/peers" > "$d/audit"
diff -u "$a/audit-b635dadc.log" "$d/audit"
cat "$d/audit"
lean -DwarningAsError=true "$a/Leakage.lean" > "$d/lean"
diff -u "$a/Leakage.log" "$d/lean"
echo 'Observer certificate checked'
cd "$z/enact"
python3 closure.py > "$d/closure"
diff -u ../evidence/enact-closure.txt "$d/closure"
python3 twins.py > "$d/twins"
diff -u ../evidence/traffic.txt "$d/twins"
cat "$d/closure" "$d/twins"
if [[ $1 != '-' ]];then
 export B=$1
 (python3 native.py; python3 ../native.py Complement.obl Erasure.obl) > "$d/n"
 diff -u ../evidence/enact-native.txt "$d/n"
 (python3 echo.py; python3 ../native.py Echo.obl) > "$d/e"
 diff -u ../evidence/echo-native.txt "$d/e"
 cat "$d/n" "$d/e"
fi
