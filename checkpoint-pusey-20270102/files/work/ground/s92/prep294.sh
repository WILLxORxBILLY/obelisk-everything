# builds steps 290 and 294 onto the latest branch head, runs the gate; no commit and no push
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223; git fetch -q origin claude/obelisk-framework-walkthrough
mkdir -p $G/keep294; for f in ActIsFact.lean ActIsFact.log ActScan.py ActScan.log obl/71a_a_third_is_needed.obl obl/receipts/71a_a_third_is_needed.json; do [ -f $F/checks/$f ] && { mkdir -p $G/keep294/$(dirname $f); cp $F/checks/$f $G/keep294/$f; }; done
cp $G/p294/EvenOnTheWay.lean $G/p294/LineScan.py $G/keep294/; cp $G/p294/72a_order_from_the_past.obl $G/keep294/obl/
git reset -q; git checkout -q -- $F/CHAIN.md $F/SHARED.md $F/STATUS.tsv $F/tools/run_all.sh $F/checks/obl/README.md; (cd $G/keep294 && find . -type f) | while read f; do rm -f $F/checks/$f; done; rm -f $F/checks/EvenOnTheWay.log $F/checks/LineScan.log $F/checks/obl/receipts/72a_order_from_the_past.json
[ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; cp -r $G/keep294/. $F/checks/
(cd $F && python3 $G/s92/w290.py && python3 $G/s92/w294.py) || exit 1
(cd /tmp/claude-0/s/503938981348/scratchpad/ml/mathlib && PATH=/tmp/claude-0/s/503938981348/scratchpad/lean/lean-4.15.0-linux/bin:$PATH timeout 290 lake env lean /home/user/obelisk-everything/$F/checks/EvenOnTheWay.lean > /home/user/obelisk-everything/$F/checks/EvenOnTheWay.log 2>&1; echo "lean $?") &
(cd $F/checks && python3 -I LineScan.py > LineScan.log; echo "count $?") &
/tmp/claude-0/s/503938981348/scratchpad/oblwork/oblbuild/rust/target/release/obelisk-lang run $F/checks/obl/72a_order_from_the_past.obl > $F/checks/obl/receipts/72a_order_from_the_past.json; wait
touch $F/checks/ActIsFact.log; git log --oneline -1 | cat
