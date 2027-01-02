# tracker #82 review probe (starscream): full rerun of uneven82.py run mode, outputs redirected to the cwd.
import os, sys
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
sys.path.insert(0, os.path.join(REPO, "records/runs/20261027-uneven-spacing"))
import uneven82 as U
if __name__ == "__main__":
    U.HERE = os.getcwd()          # results82.json / stands82.json go to the cwd, not the run folder
    sys.exit(U.main_run(U.DEFAULT_CACHE, 4))
