import sys, json, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/flow-test-run-f86d00/records/runs/20261024-flow-test")
import run_protocol as P
m = P.load_package()
wj = json.loads(json.dumps(P.job_world(m, 3, "sector", n_records=12)))
json.dump(wj["configurations"], open("seed3_configs.json", "w"))
for k in (9, 11):
    conf = wj["configurations"][k]
    print(k, [(c["label"], c["x"], c["y"], c["height"], c["departure"]) for c in conf])
