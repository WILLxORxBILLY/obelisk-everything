# step 398 onto the latest head, gate; with the word "push" it also commits and pushes
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep398 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; (cd $G/keep398 && find . -type f) | while read f; do [ -e "$F/checks/$f" ] && echo "$f"; done > $G/taken; [ -s $G/taken ] && { echo "a file of that name is there already:"; cat $G/taken; exit 1; }; cp -r $G/keep398/. $F/checks/; touch $F/checks/Going.log $F/checks/OnePast.log $F/checks/OnePastScan.log $F/checks/Agree.log $F/checks/AgreeScan.log $F/checks/Tournament.log $F/checks/TournamentScan.log $F/checks/Somewhere.log $F/checks/SomewhereScan.log
  (cd $F && python3 $G/s92/w374b.py && python3 $G/s92/w398.py && python3 $G/s92/w406.py && python3 $G/s92/w410.py && python3 $G/s92/w414.py) || exit 1
  bash $G/gate.sh 'Going OnePast Somewhere' 's394_two_branches s398_going s406_two_who_meet' > $G/g398.log 2>&1 || { cat $G/g398.log; exit 1; }; tail -3 $G/g398.log
  [ "$1" = push ] || exit 0
  bash $G/push.sh $G/msg398 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
