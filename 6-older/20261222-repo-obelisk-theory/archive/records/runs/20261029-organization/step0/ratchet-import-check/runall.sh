#!/bin/sh
# tracker #104 step 0 (ratchet): runs probe.py over every script listed in scripts.txt, in a scratch copy of the repository at 1d2af3d.
S=/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-handover-a8d468/a0119b2f-1660-49cc-864b-7333a2e7cf45/scratchpad
cd $S/copy
mkdir -p $S/probe/res
grep -v "^#" $S/probe/scripts.txt | while read -r f; do
  key=$(echo "$f" | tr '/' '_')
  out=$S/probe/res/$key.json
  rm -f $out
  env -u PYTHONPATH -u ANTHROPIC_API_KEY PROBE_OUT=$out PYTHONDONTWRITEBYTECODE=1 MPLBACKEND=Agg perl -e "alarm shift; exec @ARGV" 20 ~/.venvs/obelisk/bin/python -B $S/probe/probe.py "$f" "$(dirname $f)" < /dev/null > /dev/null 2>&1
  rc=$?
  [ -f $out ] || echo "{\"status\":\"no-report\",\"rc\":$rc}" > $out
done
echo done
