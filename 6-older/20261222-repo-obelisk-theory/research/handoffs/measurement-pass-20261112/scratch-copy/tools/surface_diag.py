"""Diagnostic on made-up records (no-dependence world): where does the residual bias in the kept-share comparison come from?"""
import random, math, zlib, sys
from collections import defaultdict
from multiprocessing import Pool
import surface_test as S

def variant_tables(aid, rows, outcome, use_sweep_rule, rng, nshuf=20):
    hl = S.HALF_LIFE_DAYS * S.DAY
    def elig(x):
        if x["bot"] or not x["registered"] or x["prior"] < S.MIN_PRIOR: return False
        if not (1 <= x["n_removed"] <= S.MAX_DISPLACED): return False
        if x["live_before"] > 0 and x["n_removed"] >= S.BLANKING_SHARE * x["live_before"]: return False
        if use_sweep_rule and x.get("near_sweep"): return False
        return True
    fates = [x["sent_back"] for x in rows]
    outs = [outcome(x) for x in rows]
    def once(f, o):
        ex = S.exposures(rows, f, hl)
        idx = [k for k, x in enumerate(rows) if elig(x)]
        if len(idx) < 8: return None
        A = [ex[k][0] + ex[k][1] for k in idx]; qA = S.quartile_fn(A)
        sh = [ex[k][0] / (ex[k][0] + ex[k][1]) for k in idx if ex[k][0] + ex[k][1] > 0]
        if not sh: return None
        med = sorted(sh)[len(sh) // 2]
        T = defaultdict(lambda: [0, 0, 0, 0])
        for k, a in zip(idx, A):
            if a > 0:
                T[(aid, qA(a))][(0 if ex[k][0] / a > med else 2) + (0 if o[k] else 1)] += 1
        return list(T.values())
    obs = once(fates, outs)
    if obs is None: return None
    groups = defaultdict(list)
    for k, x in enumerate(rows): groups[S.klass(x)].append(k)
    sh = []
    for _ in range(nshuf):
        f2 = list(fates); o2 = list(outs)
        for g in groups.values():
            p = g[:]; rng.shuffle(p)
            for a, b in zip(g, p): f2[a] = fates[b]; o2[a] = outs[b]
        t = once(f2, o2)
        if t: sh.append(t)
    return obs, sh

def job(aid):
    S.BASE_LOGIT = -3.0
    art = S.gen_article("none", 7, aid)
    rows = S.parse_article(art)
    truth = art["truth"]
    for x in rows:
        tr = truth.get(str(x["rev"]), {})
        x["truth_undone"] = bool(tr.get("undone")) and not tr.get("collateral", False)
    rng = random.Random(aid)
    out = {}
    for name, oc, sw in (("ordinary-editor undoing, sweep rule on", S.clean, True),
                         ("any undoing, sweep rule on", lambda x: x["sent_back"], True),
                         ("any undoing, sweep rule off", lambda x: x["sent_back"], False),
                         ("known fate from the generator, sweep rule on", lambda x: x["truth_undone"], True),
                         ("undoing not by a tool or automated account, owners allowed, sweep rule on",
                          lambda x: x["sent_back"] and not (x["undoer_bot"] or x["undoer_tool"] or x["collateral"]), True)):
        out[name] = variant_tables(aid, rows, oc, sw, rng)
    return out

if __name__ == "__main__":
    with Pool() as pool:
        res = pool.map(job, range(300), chunksize=8)
    for name in res[0]:
        obs = [t for r in res if r[name] for t in r[name][0]]
        raw = S.mh(obs)
        refs = []
        for m in range(20):
            v = S.mh([t for r in res if r[name] and len(r[name][1]) > m for t in r[name][1][m]])
            if v: refs.append(math.log(v))
        ref = math.exp(sum(refs) / len(refs))
        ev = sum(t[0] + t[2] for t in obs)
        print(f"{name:78s} events {ev:5d} | raw {raw:.3f} | shuffled reference {ref:.3f} | against reference {raw/ref:.3f}")
