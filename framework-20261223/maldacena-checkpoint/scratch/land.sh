#!/bin/bash
# merge the live branch, check every file it adds or changes, and push only if all pass
cd <repo>; FW=framework-20261223; S=<scratch>; W=$S/work; B=claude/obelisk-framework-walkthrough
for try in 1 2 3; do
  git fetch -q origin $B; n=$(git rev-list --count HEAD..origin/$B)
  if [ "$n" != 0 ]; then
    git log --format='merging %h %s' HEAD..origin/$B | cut -c1-140; files=$(git diff --name-only HEAD...origin/$B)
    git diff --name-status HEAD...origin/$B | grep -v -P "\t$FW/" | grep -v -P "^A\tnew/" | grep -v -P "^M\tnew/(goes-on|in-place|own-past|price-count)/" && { echo "STOP: files outside the framework folder"; exit 1; }
    git merge --no-commit --no-ff origin/$B > $S/merge.out 2>&1; u=$(git diff --name-only --diff-filter=U | grep -v "STATUS.tsv\|run_all.sh"); [ -n "$u" ] && { echo "STOP: conflict in $u"; exit 1; }
    python3 $S/resolve.py || exit 1; bash -n $FW/tools/run_all.sh || exit 1; grep -rqE "^(<<<<<<<|>>>>>>>)" $FW --include=*.md --include=*.tsv --include=*.sh && { echo "STOP: markers left"; exit 1; }
    # check the changed files three at a time; a file that passed before with the same content is not run again
    lincoln=0; mkdir -p $W/seen; : > $S/todo.txt; for f in $files; do [ -e $f ] || continue; case $f in $FW/*) ;; *) continue;; esac; case $f in
      $FW/checks/lincoln/state/*) lincoln=1;;
      */turok/obl/Donut.obl|*/turok/obl/Push.obl|*/turok/obl/Search.obl) ;;
      *.obl) echo "obl ${f#$FW/} $f" >> $S/todo.txt;;
      $FW/checks/*.lean) b=$(basename $f .lean); if [ "$(dirname $f)" = $FW/checks ] && grep -qE "(^| )$b( |;|$)" $FW/tools/run_all.sh; then grep -q "^import Mathlib" $f && k=math || k=core; echo "$k $b $f" >> $S/todo.txt; else echo "not in run_all: $f"; fi;;
      $FW/checks/*.py) b=$(basename $f .py); [ "$(dirname $f)" = $FW/checks ] && grep -qE "(^| )$b( |;)" $FW/tools/run_all.sh && echo "scan $b $f" >> $S/todo.txt;; esac; done
    xargs -r -P3 -L1 $S/check1.sh < $S/todo.txt; bad=0; while read k n f; do h=$(cat $f ${f%.py}.log 2>/dev/null | sha256sum | cut -c1-20); [ -e $W/seen/$k-$h ] || { echo "not passed: $f"; bad=1; }; done < $S/todo.txt
    if [ $lincoln = 1 ]; then h=$(cat $FW/checks/lincoln/state/* | sha256sum | cut -c1-20); [ -e $W/seen/lincoln-$h ] || { bash $FW/checks/lincoln/state/build.sh $W/lean-4.15.0-linux/bin/lean > $S/lincoln.out 2>&1 && { echo "PASS checks/lincoln/state"; touch $W/seen/lincoln-$h; } || { echo "FAIL checks/lincoln/state"; bad=1; }; }; fi
    [ $bad = 0 ] || { echo "STOP: a check failed"; exit 1; }
    git add $FW; git commit -q -m "[skip ci] Merge the live framework branch

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01K7geJgUiHg2Wv57dLvTQ3X"
  fi
  git push origin HEAD:refs/heads/$B > $S/push.out 2>&1 && { tail -1 $S/push.out; echo "PUSHED $(git rev-parse --short=9 HEAD) remote $(git ls-remote origin refs/heads/$B | cut -c1-9)"; exit 0; }
  echo "push refused, trying again"; tail -2 $S/push.out
done
