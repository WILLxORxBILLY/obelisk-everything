# Reviewer adversarial check (tracker #49): design B's pooled-over-stands plug-in under other start distributions,
# built from design-A-style per-draw scores at the G grid (one look per stand, independent blur per stand).
import sys, gzip, json, random, multiprocessing as mp
RF = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-rule-floor"
sys.path.insert(0, RF)
import rule_floor as rf
EXTRA = [g for g in range(25) if g not in rf.G_INF]

def job(a):
    g, s = a
    r = rf.task_A((g, s, 0, rf.A_DRAWS, rf.gen_G(g)))
    return g, s, r["rows"]

if __name__ == "__main__":
    flat = json.load(gzip.open(f"{RF}/work/scores.json.gz", "rt"))
    sig = (0.03, 0.1)
    with mp.get_context("fork").Pool(4, initializer=rf._init) as pool:
        ex = pool.map(job, [(g, s) for g in EXTRA for s in sig])
    A = {}
    for s in sig:
        for g in rf.G_INF:
            A[(g, s)] = sorted(flat["A"][f"{g}|{s!r}"], key=lambda r: r["j"])
    for g, s, rows in ex:
        A[(g, s)] = sorted(rows, key=lambda r: r["j"])
    print("extra (non-informative) starts:", EXTRA, [rf.G_ALL[g] for g in EXTRA])
    dists = {"G all 25": list(range(25)), "G informative 19": rf.G_INF, "h=0.1 row (0-4)": [0, 1, 2, 3, 4],
             "low near-surface {0,1,2,5}": [0, 1, 2, 5], "start 0 only": [0]}
    for s in sig:
        for name, gs in dists.items():
            for rule in ("plug", "lin"):
                # asymptotic N -> infinity: argmin of mean per-stand score
                mean = [[sum(r[rule][t][x] for g in gs for r in A[(g, s)]) / sum(len(A[(g, s)]) for g in gs) for x in range(3)] for t in range(3)]
                asym = [m.index(min(m)) for m in mean]
                line = []
                for N in (1, 3, 10, 30, 100, 300):
                    rng = random.Random(f"rv49|{s}|{name}|{rule}|{N}")
                    err = n = 0
                    for tr in range(300):
                        picks = [(rng.choice(gs), rng.randrange(rf.A_DRAWS)) for _ in range(N)]
                        for t in range(3):
                            vec = [sum(A[(g, s)][j][rule][t][x] for g, j in picks) for x in range(3)]
                            err += vec.index(min(vec)) != t; n += 1
                    line.append(f"N{N}={100*err/n:.1f}")
                print(f"sigma {s} {rule:4s} {name:28s}: " + " ".join(line) + f"   N->inf decides {[rf.DRW[a] for a in asym]}")
