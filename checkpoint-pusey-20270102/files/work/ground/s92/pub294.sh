G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; B=origin/claude/obelisk-framework-walkthrough; F=framework-20261223
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; git reset -q; git checkout -q -- $F; (cd $G/keep294 && find . -type f) | while read f; do git ls-files --error-unmatch "$F/checks/$f" >/dev/null 2>&1 || rm -f "$F/checks/$f"; done
  [ -z "$(git status --porcelain)" ] || { echo "something else is changed"; git status --short; exit 1; }
  git checkout -q --detach $B || exit 1; cp -r $G/keep294/. $F/checks/; touch $F/checks/*.log
  (cd $F && python3 $G/s92/w290.py && python3 $G/s92/w294.py) || exit 1
  bash $G/gate.sh 'OneOpposite OneEnd' '71a_a_third_is_needed 72a_order_from_the_past' > $G/g294.log 2>&1 || { cat $G/g294.log; exit 1; }; tail -2 $G/g294.log
  bash $G/push.sh $G/msg294 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
