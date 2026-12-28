import sys, time
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/flow-test-run-f86d00/records/runs/20261024-flow-test")
import run_protocol as P
m = P.load_package(); R = m.R
r = P.read_json("/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/flow-test-run-f86d00/records/runs/20261024-flow-test/out/C12-1-sweep.json")["result"]
tr = {k: [tuple(x) for x in v] for k, v in r["trajectory"].items()}
confs = P.configs_at_times(tr, r["landed"])
for k in [int(a) for a in sys.argv[1:]] or (0, 36, 40, 45, 57, 70):
    pl = [m.Place(row[1], row[2], row[3]) for _, row, _ in confs[k][1]]
    n = [0]; o = R._piece
    def c(*a): n[0] += 1; return o(*a)
    R._piece = c; t = time.process_time(); g = R.section_gap_estimate(pl, "tent", with_error=False)[0]; dt = time.process_time() - t; R._piece = o
    print(k, "h", round(pl[0].height, 6), "pieces", n[0], "%.3f s" % dt, "gap %.17g" % g, flush=True)
