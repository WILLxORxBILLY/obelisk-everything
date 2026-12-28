# tracker #89 review: compare the reviewer's full rerun with the committed outputs.
import json, sys
RUN = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261028-rate-measurability"
OUT = "/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev89/out"
a, b = json.load(open(RUN + "/results89.json")), json.load(open(OUT + "/results89.json"))
for k in ("tallies", "verdicts", "gate_c", "gate4", "stands", "blocks_done", "cut", "status", "selftests"):
    print(k, "IDENTICAL" if a[k] == b[k] else "DIFFERS")
sa, sb = json.load(open(RUN + "/stands89.json")), json.load(open(OUT + "/stands89.json"))
print("stands89.json", "IDENTICAL" if sa == sb else "DIFFERS", len(sa), len(sb))
print("preamble lines differing:", [ (x, y) for x, y in zip(a["preamble"], b["preamble"]) if x != y][:6])
