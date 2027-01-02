# step 634 onto the latest head, gate; with the word "push" it also commits and pushes
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep634 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; (cd $G/keep634 && find . -type f) | while read f; do [ -e "$F/checks/$f" ] && echo "$f"; done > $G/taken; [ -s $G/taken ] && { echo "a file of that name is there already:"; cat $G/taken; exit 1; }; cp -r $G/keep634/. $F/checks/; touch $F/checks/RolledUp.log $F/checks/RolledUpScan.log
  (cd $F && python3 $G/s92/w634.py) || exit 1
  bash $G/gate.sh 'Somewhere Going' 's510_only_the_i s514_two_kinds' > $G/g634.log 2>&1 || { cat $G/g634.log; exit 1; }; tail -3 $G/g634.log
  [ "$1" = push ] || exit 0
  bash $G/push.sh $G/msg634 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
