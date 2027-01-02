# ship_retry.sh same arguments as ship.sh : if the push is refused because the branch moved, undo the local commit softly and ship again, with the whole gate each time. Only after the user's yes.
G=/tmp/claude-0/s/503938981348/scratchpad/work/ground; cd /home/user/obelisk-everything; subj=$(head -1 "$5")
for i in 1 2 3 4 5; do
  if [ "$(git log --format=%s -1)" = "$subj" ] && [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/claude/obelisk-framework-walkthrough)" ]; then git reset -q --soft HEAD~1; fi
  bash $G/ship.sh "$1" "$2" "$3" "$4" "$5" > $G/ship.out 2>&1; r=$?; tail -4 $G/ship.out; [ $r = 0 ] && { echo "shipped at try $i"; exit 0; }; grep -q "NOT PUSHED: the branch moved" $G/ship.out || { cat $G/ship.out; exit 1; }
done; exit 1
