# tracker #78 review probe (starscream; NOT pre-committed): rerun six78.py's run mode unchanged, writing
# results78.json into this probe's output folder instead of the run folder (only HERE is redirected after import).
import os, sys
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(WT, "records/runs/20261027-six-looks")
OUT = sys.argv[1]
sys.path.insert(0, RUN)
import six78
six78.HERE = OUT
if __name__ == "__main__":
    sys.exit(six78.main_run(six78.DEFAULT_CACHE, 4))
