# move my uncommitted change onto the newest branch with a three-way merge per file; stop on any conflict
cd /home/user/obelisk-everything; B=claude/obelisk-framework-walkthrough; D=/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/reland; rm -rf $D; mkdir -p $D
git add -A framework-20261223; git diff --cached --binary HEAD > $D/mine.patch; old=$(git rev-parse HEAD); git stash -q
timeout 60 git fetch -q origin $B; git checkout -q --detach origin/$B; git log --oneline $old..HEAD | cat
git apply --3way --index $D/mine.patch 2>&1 | grep -i "conflict\|error"; git diff --name-only --diff-filter=U
