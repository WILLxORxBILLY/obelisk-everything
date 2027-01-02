# correction of step 558 onto the latest head, gate, commit, push. Touches two files of step 558 and three ledgers
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
git fetch -q origin claude/obelisk-framework-walkthrough
[ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1
cp "$G/keep559/WriterScan.py" "$G/keep559/WriterScan.log" "$F/checks/"
(cd $F && python3 $G/s92/w559.py) || exit 1
bash $G/gate.sh 'Somewhere Going' 's510_only_the_i s514_two_kinds' > $G/g559.log 2>&1 || { tail -5 $G/g559.log; exit 1; }
tail -2 $G/g559.log
bash $G/push.sh $G/msg559 && echo "published"
