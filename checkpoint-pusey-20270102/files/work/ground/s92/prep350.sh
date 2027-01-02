# step 350 onto the latest head, gate; with the word "push" it also commits and pushes
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep350 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; (cd $G/keep350 && find . -type f) | while read f; do [ -e "$F/checks/$f" ] && echo "$f"; done > $G/taken; [ -s $G/taken ] && { echo "a file of that name is there already:"; cat $G/taken; exit 1; }; cp -r $G/keep350/. $F/checks/; touch $F/checks/AtPlace.log $F/checks/RoomRingScan.log $F/checks/RoundLinkScan.log $F/checks/BendNews.log $F/checks/BendNewsScan.log
  (cd $F && python3 $G/s92/w350.py && python3 $G/s92/w358.py) || exit 1
  bash $G/gate.sh 'OneOpposite OneEnd' 's350_at_one_point s354_round_a_link' > $G/g350.log 2>&1 || { cat $G/g350.log; exit 1; }; tail -3 $G/g350.log
  [ "$1" = push ] || exit 0
  bash $G/push.sh $G/msg350 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
