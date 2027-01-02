# the proof of step 622 without an assumption it does not need; gate, commit, push
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1
  cp $G/keep622/HoldAndPart.lean $F/checks/; cp $G/keep622/HoldAndPart.log $F/checks/; touch $F/checks/HoldAndPart.log
  bash $G/gate.sh 'Somewhere Going' 's510_only_the_i s514_two_kinds' > $G/g623.log 2>&1 || { tail -5 $G/g623.log; exit 1; }
  tail -1 $G/g623.log
  bash $G/push.sh $G/msg623 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
