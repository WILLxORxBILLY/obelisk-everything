# step 314 onto the latest head, gate; with the word "push" it also commits and pushes
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep314 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; (cd $G/keep314 && find . -type f) | while read f; do [ -e "$F/checks/$f" ] && echo "$f"; done > $G/taken; [ -s $G/taken ] && { echo "a file of that name is there already:"; cat $G/taken; exit 1; }; cp -r $G/keep314/. $F/checks/; touch $F/checks/Meeting.log $F/checks/MeetingScan.log
  (cd $F && python3 $G/s92/w314.py) || exit 1
  (cd /tmp/claude-0/s/503938981348/scratchpad/ml/mathlib && PATH=/tmp/claude-0/s/503938981348/scratchpad/lean/lean-4.15.0-linux/bin:$PATH timeout 280 lake env lean /home/user/obelisk-everything/$F/checks/EvenOnTheWay.lean 2>&1) | cmp -s - $F/checks/EvenOnTheWay.log && echo "EvenOnTheWay.lean compiles as logged" || { echo "EvenOnTheWay.lean DOES NOT"; exit 1; }; touch $F/checks/EvenOnTheWay.log
  bash $G/gate.sh 'OneOpposite OneEnd' '76a_any_two_can_meet' > $G/g314.log 2>&1 || { cat $G/g314.log; exit 1; }; tail -3 $G/g314.log
  [ "$1" = push ] || exit 0
  bash $G/push.sh $G/msg314 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
