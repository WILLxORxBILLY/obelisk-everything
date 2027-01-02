# step 426 onto the latest head, gate; with the word "push" it also commits and pushes
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep426 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach origin/claude/obelisk-framework-walkthrough || exit 1; (cd $G/keep426 && find . -type f) | while read f; do [ -e "$F/checks/$f" ] && echo "$f"; done > $G/taken; [ -s $G/taken ] && { echo "a file of that name is there already:"; cat $G/taken; exit 1; }; cp -r $G/keep426/. $F/checks/; touch $F/checks/TakeIn.log $F/checks/TakeInScan.log $F/checks/BushScan.log $F/checks/AgreeBushScan.log $F/checks/Asking.log $F/checks/AskingScan.log $F/checks/AskingStarts.log $F/checks/AskingSides.log $F/checks/Between.log $F/checks/BetweenScan.log $F/checks/PortAsking.log $F/checks/PortAskingScan.log $F/checks/TwoAlike.log $F/checks/TwoAlikeScan.log $F/checks/EachWithEach.log $F/checks/EachWithEachScan.log
  (cd $F && python3 $G/s92/w402b.py && python3 $G/s92/w422b.py && python3 $G/s92/w426.py && python3 $G/s92/w430.py && python3 $G/s92/w434.py && python3 $G/s92/w438.py && python3 $G/s92/w442.py && python3 $G/s92/w446.py && python3 $G/s92/w450.py && python3 $G/s92/w454.py) || exit 1
  bash $G/gate.sh 'Somewhere Going' 's406_two_who_meet s438_an_asking s438_least_start s450_two_alike' > $G/g426.log 2>&1 || { cat $G/g426.log; exit 1; }; tail -3 $G/g426.log
  [ "$1" = push ] || exit 0
  bash $G/push.sh $G/msg426 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
