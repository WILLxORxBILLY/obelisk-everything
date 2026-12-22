# Reviewer check (tracker #49): the three truths of a draw share the same noise vectors (same key); cluster-level paired test.
import sys, gzip, json, math, random
RF = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-rule-floor"
sys.path.insert(0, RF)
import rule_floor as rf
flat = json.load(gzip.open(f"{RF}/work/scores.json.gz", "rt"))
sc = {n: {(int(k.split('|')[0]), float(k.split('|')[1])): v for k, v in flat[n].items()} for n in ("A", "Apool", "MC", "MCJ")}
def sign_p(b, c):
    n = b + c; m = min(b, c)
    return min(1.0, 2 * sum(math.comb(n, i) for i in range(m + 1)) / 2 ** n) if n else 1.0
for s in rf.SIGMAS:
    for k in (32, 64, 100):
        for other in ("pplug", "plin"):
            ds = []
            for g in rf.G_INF:
                dp = [rf.decisions_for(sc, "plug", g, s, t, k) for t in range(3)]
                do = [rf.decisions_for(sc, other, g, s, t, k) for t in range(3)]
                for gi in range(len(dp[0])):
                    ds.append(sum((do[t][gi][0] == t) - (dp[t][gi][0] == t) for t in range(3)))
            pos = sum(d > 0 for d in ds); neg = sum(d < 0 for d in ds)
            # cluster bootstrap CI of the error-rate difference (plug - other)
            rng = random.Random(f"rv49|{s}|{k}|{other}")
            n = len(ds); bs = sorted(sum(rng.choice(ds) for _ in range(n)) / (3 * n) for _ in range(4000))
            print(f"sigma {s} k={k} {other}: clusters {n}, pooled better {pos}, plug better {neg}, cluster sign p {sign_p(neg, pos):.3g}; "
                  f"err diff {100*sum(ds)/(3*n):.1f} pts, cluster-bootstrap 95% [{100*bs[100]:.1f}, {100*bs[3899]:.1f}]")
