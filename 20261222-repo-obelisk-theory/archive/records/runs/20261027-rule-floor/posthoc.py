# SPDX-License-Identifier: MIT
"""Post-hoc reading of the rule-floor run's saved scores (tracker #49). Written AFTER the run; nothing here
was predicted. Reads work/scores.json.gz and reuses rule_floor.decisions_for (same groups and tie keys).
    /usr/bin/python3 posthoc.py > posthoc-output.txt
1. Paired comparison of plug-in with each pooled rule at k = 32, 64, 100: decisions where exactly one of the
   two is right (b = plug right only, c = pooled right only), with an exact two-sided sign-test p on b + c.
2. Decision split (rows true tent/sector/sweep, columns decided) at grid starts 0, 1, 2, 5, 9, k = 100.
3. MC effective sample size restricted to the true hypothesis (the ESS table in the run covers all nine
   truth-hypothesis pairs, including wrong hypotheses far from the noisy end).
"""
import gzip, json, math, os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import rule_floor as rf

with gzip.open(os.path.join(HERE, "work", "scores.json.gz"), "rt") as f:
    flat = json.load(f)
sc = {}
for name in ("A", "Apool", "MC", "MCJ"):
    sc[name] = {}
    for key, v in flat[name].items():
        g, s = key.split("|")
        sc[name][(int(g), float(s))] = v
print(f"tracker #49 posthoc.py; scores sha256 {rf.sha256_file(os.path.join(HERE, 'work', 'scores.json.gz'))}")

def sign_p(b, c):
    n = b + c
    if n == 0:
        return 1.0
    m = min(b, c)
    p = sum(math.comb(n, i) for i in range(m + 1)) / 2 ** n
    return min(1.0, 2 * p)

print("\n1. Paired: plug-in against a pooled rule, all 19 starts, 3 truths (b = only plug right, c = only pooled right)")
for s in rf.SIGMAS:
    for k in (32, 64, 100):
        row = []
        for other in ("lin", "pplug", "plin"):
            b = c = 0
            for g in rf.G_INF:
                for t in range(3):
                    dp = rf.decisions_for(sc, "plug", g, s, t, k)
                    do = rf.decisions_for(sc, other, g, s, t, k)
                    for x, y in zip(dp, do):
                        b += (x[0] == t) and (y[0] != t)
                        c += (x[0] != t) and (y[0] == t)
            row.append(f"{other}: b={b} c={c} p={sign_p(b, c):.3g}")
        print(f"  sigma {s} k={k}: " + " | ".join(row))
# k >= 32 pooled across k is not independent (same draws); reported per k only.

print("\n2. Decision split at k = 100 (rows: true tent, sector, sweep; columns: decided tent, sector, sweep)")
for s in rf.SIGMAS:
    for g in (0, 1, 2, 5, 9):
        parts = []
        for rule in ("plug", "lin", "pplug", "plin"):
            m = [[0] * 3 for _ in range(3)]
            for t in range(3):
                for dec, _ in rf.decisions_for(sc, rule, g, s, t, 100):
                    m[t][dec] += 1
            parts.append(f"{rule} {m}")
        print(f"  sigma {s} start {g}: " + " ; ".join(parts))
for s in rf.MC_SIGMAS:
    for g in rf.MC_STARTS:
        parts = []
        for rule in ("mc", "mcj"):
            m = [[0] * 3 for _ in range(3)]
            for t in range(3):
                for dec, _ in rf.decisions_for(sc, rule, g, s, t, 100):
                    m[t][dec] += 1
            parts.append(f"{rule} {m}")
        print(f"  MC sigma {s} start {g}: " + " ; ".join(parts))

print("\n3. MC effective sample size, true hypothesis only (and all pairs, for comparison)")
for name in ("MC", "MCJ"):
    for s in rf.MC_SIGMAS:
        tr = sorted(r["ess"][t][t] for g in rf.MC_STARTS for r in sc[name][(g, s)] for t in range(3))
        al = sorted(e for g in rf.MC_STARTS for r in sc[name][(g, s)] for t in range(3) for e in r["ess"][t])
        q = lambda v, p: v[int(p * (len(v) - 1))]
        print(f"  {name} sigma {s}: true hypothesis n={len(tr)} min {tr[0]:.1f} p05 {q(tr, .05):.1f} median {q(tr, .5):.1f} "
              f"(share < 20: {sum(e < 20 for e in tr) / len(tr):.3f}); all pairs p05 {q(al, .05):.1f} median {q(al, .5):.1f}")


# ---- 4. Cluster-level re-analysis (review F3, added after starscream's review) -------------------------------
# The three truths of a look share the same noise (the key carries no truth), so the three decisions of one
# (start, group) are not independent. Unit here: the (start, group) cluster, three decisions each.
# - error rate: 95% interval by cluster bootstrap (2,000 resamples of clusters, seed "rf49-posthoc-F3");
# - paired comparison: per cluster d = errors(plug) - errors(other) in -3..3; exact two-sided sign test on the
#   clusters with d != 0; bootstrap 95% interval of the error difference (points).
import random as _random

def clusters(rule, s, k):
    out = []
    for g in rf.G_INF:
        per_t = [rf.decisions_for(sc, rule, g, s, t, k) for t in range(3)]
        for gi in range(len(per_t[0])):
            out.append(sum(per_t[t][gi][0] != t for t in range(3)))
    return out

def boot_ci(vals, fn, n=2000, seed="rf49-posthoc-F3"):
    rng = _random.Random(seed)
    m = len(vals)
    st = sorted(fn([vals[rng.randrange(m)] for _ in range(m)]) for _ in range(n))
    return st[int(0.025 * n)], st[int(0.975 * n) - 1]

print("\n4. Cluster level ((start, group) clusters of three truths sharing noise; review F3)")
print("  4a. error %, cluster-bootstrap 95% interval (Clopper-Pearson in the tables treats the 3 truths as independent)")
for s in rf.SIGMAS:
    parts = []
    for rule in ("plug", "lin", "pplug", "plin"):
        for k in (32, 64, 100):
            c = clusters(rule, s, k)
            rate = lambda v: 100.0 * sum(v) / (3 * len(v))
            lo, hi = boot_ci(c, rate)
            parts.append(f"{rule} k{k} {rate(c):.1f} [{lo:.1f}, {hi:.1f}] (n clusters {len(c)})")
    print(f"  sigma {s}: " + " | ".join(parts))
print("  4b. paired, plug against other rule: clusters plug better / other better, sign-test p, error difference (points) [boot 95%]")
for s in rf.SIGMAS:
    for k in (32, 64, 100):
        parts = []
        cp = clusters("plug", s, k)
        for other in ("lin", "pplug", "plin"):
            co = clusters(other, s, k)
            d = [a - b for a, b in zip(cp, co)]
            nb, nc = sum(x < 0 for x in d), sum(x > 0 for x in d)
            diff = lambda v: 100.0 * sum(v) / (3 * len(v))
            lo, hi = boot_ci(d, diff)
            parts.append(f"{other}: {nb}/{nc} p={sign_p(nb, nc):.3g} diff {diff(d):.1f} [{lo:.1f}, {hi:.1f}]")
        print(f"  sigma {s} k={k}: " + " | ".join(parts))
