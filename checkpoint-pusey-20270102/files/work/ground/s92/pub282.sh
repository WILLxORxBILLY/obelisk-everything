G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; B=origin/claude/obelisk-framework-walkthrough
for i in 1 2 3 4; do
  git fetch -q origin claude/obelisk-framework-walkthrough; rm -rf $G/pc/keep; cp -r framework-20261223/primitive-closure $G/pc/keep
  git reset -q; git checkout -q -- framework-20261223/CHAIN.md framework-20261223/SHARED.md framework-20261223/STATUS.tsv framework-20261223/tools/run_all.sh; rm -rf framework-20261223/primitive-closure
  git checkout -q --detach $B || exit 1; [ -e framework-20261223/primitive-closure ] && { echo "someone else made the folder"; exit 1; }
  cp -r $G/pc/keep framework-20261223/primitive-closure; (cd framework-20261223 && python3 $G/s92/w282.py) || exit 1
  bash $G/gate.sh 'OneOpposite OneEnd' '56a_change_of_side' > $G/g282.log 2>&1 || { cat $G/g282.log; exit 1; }; tail -2 $G/g282.log
  bash $G/push.sh $G/msg282 && { echo "published at try $i"; exit 0; }
  git reset -q --soft HEAD~1
done; exit 1
