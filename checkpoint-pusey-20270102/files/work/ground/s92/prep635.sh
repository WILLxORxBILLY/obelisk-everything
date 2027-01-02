# two lines on step 626 set right, gate, commit, push
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1
  (cd $F && python3 $G/s92/w635.py) || exit 1
  bash $G/gate.sh 'Somewhere Going' 's510_only_the_i s514_two_kinds' > $G/g635.log 2>&1 || { tail -5 $G/g635.log; exit 1; }
  tail -1 $G/g635.log
  bash $G/push.sh $G/msg635 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
