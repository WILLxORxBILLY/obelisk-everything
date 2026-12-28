# tracker #89 review (starscream): full rerun of rate89.py run mode, outputs redirected to the reviewer's scratch dir.
import sys, os
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261028-rate-measurability"
OUT = "/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev89/out"
sys.path.insert(0, RUN)
import rate89  # noqa
if __name__ == "__main__":
    rate89.HERE = OUT   # results89.json and stands89.json go to OUT, never the run folder
    sys.exit(rate89.main_run(rate89.DEFAULT_CACHE, 4))
