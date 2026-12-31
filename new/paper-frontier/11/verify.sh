#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
w=$(mktemp -d)
trap 'rm -rf -- "$w"' EXIT
for f in Routing Contact; do
 git show 1b55ff4aff1cacda7c334b8e086d3852c6af5b1e:new/relational-origin/resident/$f.lean > "$w/$f.lean"
 "$LEAN36" "$w/$f.lean" >"$w/$f.log"
 if grep -E 'sorryAx|error:' "$w/$f.log";then exit 1;fi
done
mkdir "$w/noise"
for f in algebra.py noise/{check.py,checks.log,certified.py,rows.py};do
 git show 02842cd1628581b524b43c5e41eeb333a73cd187:new/blueprint-quadratic/$f >"$w/$f"
done
(cd "$w/noise";python3 -B check.py|diff -u checks.log -)
"$LEAN36" -DwarningAsError=true Budget.lean|diff -u budget.log -
"$LEAN36" -DwarningAsError=true Bound.lean|diff -u bound.log -
for i in 6 8;do python3 -I native.py "$i"|diff -u "$i/Paid$i.obl" -;done
python3 -I certify.py|diff -u proofs.json -
python3 -I market.py|diff -u market.json -
python3 -I feedback.py|diff -u feedback.json -
python3 -I joint.py|diff -u joint.json -
python3 -I sizes.py|diff -u sizes.json -
if [[ ${REBUILD:-0} == 1 ]];then
 (cd "$w";python3 -I "$OLDPWD/tree.py")
 for r in 6 8;do
   diff -u tree$r.json "$w/tree$r.json"
   for t in 1 2;do python3 -I build.py "$r" "$t";done
 done
fi
(cd ..;python3 -I audit.py;python3 -I replay.py Paid6;python3 -I replay.py Paid8)
python3 -I plates.py
git diff --exit-code -- lab.html frontier.svg ages.svg paths.svg
echo '11 passed'
