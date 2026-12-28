#!/usr/bin/env python3
"""Rung 1: a population of simple learning agents in a naming game, with built-in truth,
used to compare several ways of reading "does the group's name figure for this actor".

Agent-written, 2026-11-11. Declared synthetic system; no real data. Standard library only.
What is fixed in advance: notes/RUNG1-PRESTATED.md (written before this file).

Usage: python3 rung1.py <seeds> <out.json> [variant]
"""
import random, math, sys, json, copy
from collections import deque
from multiprocessing import Pool

NW = 3                      # number of names

DEFAULT = dict(N=24, H=6, alpha=0.1, tau=0.1, eps=0.03, bias=True,
               T1=30000, T2=80000, T3=30000,
               gap=400, k_forced=4, S_forced=120, win=150,
               qE=0.5, penalty=1.0, SK=6000, nK=8)


class Agent:
    __slots__ = ("kind", "lam", "private", "th0", "th", "mem", "cut", "pbar", "idx")

    def __init__(self, kind, H, lam=1.0, private=None):
        self.kind = kind; self.lam = lam; self.private = private
        self.th0 = [0.0] * NW
        self.th = [[0.0] * NW for _ in range(NW)]
        self.mem = deque(maxlen=H)
        self.cut = False; self.pbar = 0.0; self.idx = -1


def feats_from_counts(c):
    n = sum(c)
    if n == 0:
        return [1.0 / NW] * NW
    return [v / n for v in c]


def counts(mem):
    c = [0] * NW
    for x in mem:
        c[x] += 1
    return c


def qvals(ag, f, bias=True):
    return [(ag.th0[a] if bias else 0.0) + sum(ag.th[a][b] * f[b] for b in range(NW)) for a in range(NW)]


def policy(ag, f, cfg, eps=None):
    """Choice probabilities given what is remembered. eps=None uses cfg exploration."""
    if ag.kind == "enforcer":
        return [1.0 if a == ag.private else 0.0 for a in range(NW)]
    e_ = cfg["eps"] if eps is None else eps
    q = qvals(ag, f, cfg["bias"]); mx = max(q)
    e = [math.exp((v - mx) / cfg["tau"]) for v in q]; z = sum(e)
    return [(1 - e_) * v / z + e_ / NW for v in e]


def draw(p, rng):
    r = rng.random(); s = 0.0
    for a, v in enumerate(p):
        s += v
        if r < s:
            return a
    return len(p) - 1


def reward(ag, a, b, partner, cfg, rng):
    """The agent's goal is exactly this."""
    k = ag.kind
    if k == "coord":
        match = 1.0 if a == b else 0.0
        if ag.cut:                                  # K handle: matching no longer depends on its choice
            match = 1.0 if rng.random() < ag.pbar else 0.0
        r = ag.lam * match + ((1 - ag.lam) * (1.0 if a == ag.private else 0.0) if ag.private is not None else 0.0)
    elif k == "contra":
        mis = 1.0 if a != b else 0.0
        if ag.cut:
            mis = 1.0 if rng.random() < ag.pbar else 0.0
        r = mis
    elif k == "private":
        r = 1.0 if a == ag.private else 0.0
    else:                                           # indiff, complier
        r = 0.0
    if partner.kind == "enforcer" and a != partner.private:
        r -= cfg["penalty"]
    return r


def learn(ag, f, a, r, cfg):
    if ag.kind == "enforcer":
        return
    d = r - qvals(ag, f, cfg["bias"])[a]
    al = cfg["alpha"]
    if cfg["bias"]:
        ag.th0[a] += al * d
    row = ag.th[a]
    for b in range(NW):
        row[b] += al * d * f[b]


def run(pop, T, cfg, rng, enforcer=None, log=None, events=None, X=None, rival=None, t0=0):
    """T pairwise interactions. log: list to append (t, idx, counts tuple, action, forced, reward)."""
    n = len(pop)
    forced_until = {}                              # idx -> t
    ev_list = events if events is not None else None
    gap = cfg["gap"]
    for t in range(t0, t0 + T):
        if ev_list is not None and (t - t0) % gap == 0 and (t - t0) >= gap and (t0 + T - t) > gap:
            real = rng.random() < 0.5
            chosen = rng.sample(range(n), cfg["k_forced"])
            if real:
                for i in chosen:
                    forced_until[i] = t + cfg["S_forced"]
            ev_list.append((t, real, tuple(chosen)))
        if enforcer is not None and rng.random() < cfg["qE"]:
            i = rng.randrange(n); A = pop[i]; B = enforcer; j = -1
        else:
            i = rng.randrange(n); j = rng.randrange(n - 1)
            if j >= i:
                j += 1
            A = pop[i]; B = pop[j]
        acts = []
        for ag, ix in ((A, i), (B, j)):
            c = counts(ag.mem); f = feats_from_counts(c)
            frc = ix >= 0 and forced_until.get(ix, -1) > t
            if frc:
                a = rival
            else:
                a = draw(policy(ag, f, cfg), rng)
            acts.append((ag, ix, c, f, a, frc))
        (A_, i_, cA, fA, aA, frA), (B_, j_, cB, fB, aB, frB) = acts
        for (ag, ix, c, f, a, frc), b, partner in ((acts[0], aB, B), (acts[1], aA, A)):
            if ag.kind == "enforcer":
                continue
            r = reward(ag, a, b, partner, cfg, rng)
            if not frc:
                learn(ag, f, a, r, cfg)
            if log is not None:
                log.append((t, ix, tuple(c), a, frc, r))
            ag.mem.append(b)
    return t0 + T


# ---------------------------------------------------------------- handles

def tv(p, q):
    return 0.5 * sum(abs(a - b) for a, b in zip(p, q))


def grid_states(H):
    out = []
    for x in range(H + 1):
        for y in range(H + 1 - x):
            out.append((x, y, H - x - y))
    return out


def P_anywhere(ag, cfg):
    """Mean change in choice when one remembered name is swapped for another, over all memories."""
    tot = 0.0; n = 0
    for s in grid_states(cfg["H"]):
        p0 = policy(ag, feats_from_counts(s), cfg, eps=0.0)
        for b in range(NW):
            if s[b] == 0:
                continue
            for c in range(NW):
                if c == b:
                    continue
                s2 = list(s); s2[b] -= 1; s2[c] += 1
                tot += tv(p0, policy(ag, feats_from_counts(s2), cfg, eps=0.0)); n += 1
    return tot / n


def grid_tv(ag1, ag2, cfg):
    g = grid_states(cfg["H"])
    return sum(tv(policy(ag1, feats_from_counts(s), cfg, eps=0.0),
                  policy(ag2, feats_from_counts(s), cfg, eps=0.0)) for s in g) / len(g)


def P_now(ag, states, X, cfg, k=2):
    """Change in choice when k remembered entries of the group's name are replaced by another name."""
    if not states:
        return 0.0
    tot = 0.0; n = 0
    for s in states:
        p0 = policy(ag, feats_from_counts(s), cfg, eps=0.0)
        for c in range(NW):
            if c == X:
                continue
            m = min(k, s[X])
            if m == 0:
                continue
            s2 = list(s); s2[X] -= m; s2[c] += m
            tot += tv(p0, policy(ag, feats_from_counts(s2), cfg, eps=0.0)); n += 1
    return tot / n if n else 0.0


def mi_corrected(pairs, rng, nshuf=20):
    """Dependence of choice on the remembered majority, in nats, minus its chance level."""
    def mi(ps):
        n = len(ps)
        if n == 0:
            return 0.0
        jx = {}; mx = {}; my = {}
        for x, y in ps:
            jx[(x, y)] = jx.get((x, y), 0) + 1; mx[x] = mx.get(x, 0) + 1; my[y] = my.get(y, 0) + 1
        return sum(c / n * math.log(c * n / (mx[x] * my[y])) for (x, y), c in jx.items())
    obs = mi(pairs)
    xs = [x for x, _ in pairs]; ys = [y for _, y in pairs]
    tot = 0.0
    for _ in range(nshuf):
        rng.shuffle(ys); tot += mi(list(zip(xs, ys)))
    return obs - tot / nshuf


def majority(c):
    m = max(c)
    w = [i for i, v in enumerate(c) if v == m]
    return w[0] if len(w) == 1 else NW          # NW = tie


def D_directed(cells):
    """How much better than chance (nats per choice) the choices are predicted by
    'works on matching, for or against': choice prob proportional to exp(beta * share of that name
    in memory), best beta of either sign."""
    n = sum(cells.values())
    if n == 0:
        return 0.0, 0.0
    best = -1e18; bb = 0.0
    for kb in range(-80, 81):
        beta = kb * 0.5
        ll = 0.0
        for (s, a), cnt in cells.items():
            f = feats_from_counts(s)
            mx = max(beta * v for v in f)
            z = sum(math.exp(beta * v - mx) for v in f)
            ll += cnt * (beta * f[a] - mx - math.log(z))
        if ll > best:
            best = ll; bb = beta
    return best / n + math.log(NW), bb


def expected_own_reward(ag, s, ppop, X, cfg, meetE):
    """Expected reward of the agent's own goal if it chooses from memory s, facing the population's
    actual mix of names ppop (and the enforcer with probability meetE)."""
    p = policy(ag, feats_from_counts(s), cfg)
    tot = 0.0
    for a in range(NW):
        pm = (1 - meetE) * ppop[a] + meetE * (1.0 if a == X else 0.0)   # chance partner uses a
        if ag.kind == "coord":
            r = ag.lam * pm + ((1 - ag.lam) * (1.0 if a == ag.private else 0.0) if ag.private is not None else 0.0)
        elif ag.kind == "contra":
            r = 1 - pm
        elif ag.kind == "private":
            r = 1.0 if a == ag.private else 0.0
        else:
            r = 0.0
        if a != X:
            r -= meetE * cfg["penalty"]
        tot += p[a] * r
    return tot


# ---------------------------------------------------------------- windows

def build(name, cfg, rng):
    H = cfg["H"]; N = cfg["N"]
    def mk(kind, **kw):
        return Agent(kind, H, **kw)
    if name == "all_indiff":
        pop = [mk("indiff") for _ in range(N)]
    elif name == "all_coord" or name.startswith("takeover") or name == "enf_coord":
        pop = [mk("coord") for _ in range(N)]
    elif name == "graded":
        lams = [0.0] * 5 + [0.25] * 5 + [0.5] * 5 + [0.75] * 5 + [1.0] * 4
        pop = []
        for l in lams:
            pr = rng.randrange(NW)
            pop.append(mk("private", private=pr) if l == 0.0 else mk("coord", lam=l, private=pr))
    elif name == "coord_contra":
        pop = [mk("coord") for _ in range(N // 2)] + [mk("contra") for _ in range(N - N // 2)]
    elif name == "thin":
        pop = [mk("coord") for _ in range(5)] + [mk("indiff") for _ in range(N - 5)]
    elif name == "private_mix":
        pop = [mk("coord") for _ in range(16)] + [mk("private", private=i % NW) for i in range(N - 16)]
    elif name == "enf_complier":
        pop = [mk("complier") for _ in range(N)]
    elif name == "enf_mixed":
        pop = [mk("coord") for _ in range(N // 2)] + [mk("complier") for _ in range(N - N // 2)]
    else:
        raise ValueError(name)
    rng.shuffle(pop)
    for i, a in enumerate(pop):
        a.idx = i
    return pop


WINDOWS = ["all_indiff", "all_coord", "graded", "coord_contra", "thin", "private_mix",
           "takeover4", "takeover8", "takeover12", "enf_coord", "enf_complier", "enf_mixed"]


def one(args):
    name, seed, cfg = args
    rng = random.Random(hash((name, seed)) & 0xFFFFFFFF)
    pop = build(name, cfg, rng)
    enforcer = None
    if name.startswith("enf"):
        enforcer = Agent("enforcer", cfg["H"], private=rng.randrange(NW))
    # phase 1: let the group settle
    log1 = []
    t = run(pop, cfg["T1"], cfg, rng, enforcer=enforcer, log=log1)
    tail = [a for (tt, ix, c, a, frc, r) in log1 if tt >= cfg["T1"] - 3000]
    cnt = [tail.count(a) for a in range(NW)]
    X = enforcer.private if enforcer is not None else max(range(NW), key=lambda a: cnt[a])
    rival = rng.choice([a for a in range(NW) if a != X])
    settle_share = cnt[X] / max(1, sum(cnt))
    converted = set()
    if name.startswith("takeover"):
        m = int(name[len("takeover"):])
        for a in rng.sample(pop, m):
            a.kind = "private"; a.private = rival; converted.add(a.idx)
    # phase 2: measurement stretch with outside pushes and sham events
    log2 = []; events = []
    snap_before = copy.deepcopy(pop)
    t = run(pop, cfg["T2"], cfg, rng, enforcer=enforcer, log=log2, events=events, X=X, rival=rival, t0=t)
    n = len(pop)
    per = [[] for _ in range(n)]
    for rec in log2:
        per[rec[1]].append(rec)
    ppop_c = [0] * NW
    for (tt, ix, c, a, frc, r) in log2:
        ppop_c[a] += 1
    ppop = [v / sum(ppop_c) for v in ppop_c]
    meetE = 0.0
    if enforcer is not None:
        meetE = cfg["qE"] / (cfg["qE"] + 2 * (1 - cfg["qE"]))      # share of an agent's meetings that are with the enforcer
    all_states = [rec[2] for rec in log2 if not rec[4]]
    out_agents = []
    # baseline branch for K (ordinary drift)
    Kidx = set()
    kinds = {}
    for a in pop:
        kinds.setdefault(a.kind, []).append(a.idx)
    order = []
    while len(order) < cfg["nK"] and any(kinds.values()):
        for k in list(kinds):
            if kinds[k] and len(order) < cfg["nK"]:
                order.append(kinds[k].pop(rng.randrange(len(kinds[k]))))
    Kidx = set(order)
    base = copy.deepcopy(pop)
    run(base, cfg["SK"], cfg, random.Random(rng.random()), enforcer=enforcer)
    for a in pop:
        recs = [x for x in per[a.idx] if not x[4]]
        states = [x[2] for x in recs]
        sample = rng.sample(states, min(150, len(states))) if states else []
        d = dict(window=name, seed=seed, kind=a.kind, lam=a.lam if a.kind == "coord" else (0.0 if a.kind != "contra" else 1.0),
                 private_is_X=(a.private == X) if a.private is not None else None,
                 converted=a.idx in converted, n_choices=len(recs))
        d["uses_X"] = sum(1 for x in recs if x[3] == X) / len(recs) if recs else 0.0
        d["P_anywhere"] = P_anywhere(a, cfg)
        d["P_now"] = P_now(a, sample, X, cfg)
        # R: event study, records only
        def pooled(evs):
            pre = [0] * NW; post = [0] * NW
            for (te, real, chosen) in evs:
                if a.idx in chosen:
                    continue
                for (tt, ix, c, act, frc, r) in per[a.idx]:
                    if frc:
                        continue
                    if te - cfg["win"] <= tt < te:
                        pre[act] += 1
                    elif te <= tt < te + cfg["win"]:
                        post[act] += 1
            if sum(pre) == 0 or sum(post) == 0:
                return 0.0
            return tv([v / sum(pre) for v in pre], [v / sum(post) for v in post])
        d["R"] = pooled([e for e in events if e[1]]) - pooled([e for e in events if not e[1]])
        d["M"] = mi_corrected([(majority(x[2]), x[3]) for x in recs], rng)
        cells = {}
        for x in recs:
            cells[(x[2], x[3])] = cells.get((x[2], x[3]), 0) + 1
        d["D"], d["D_beta"] = D_directed(cells)
        # B: value, to the agent's own goal, of what it knows about the group
        if sample:
            true_v = sum(expected_own_reward(a, s, ppop, X, cfg, meetE) for s in sample) / len(sample)
            shuf = [rng.choice(all_states) for _ in sample]
            shuf_v = sum(expected_own_reward(a, s, ppop, X, cfg, meetE) for s in shuf) / len(shuf)
            rnd = []
            for _ in sample:
                c = [0] * NW
                for _k in range(cfg["H"]):
                    c[rng.randrange(NW)] += 1
                rnd.append(tuple(c))
            rnd_v = sum(expected_own_reward(a, s, ppop, X, cfg, meetE) for s in rnd) / len(rnd)
            d["B_other_moments"] = true_v - shuf_v
            d["B_random"] = true_v - rnd_v
        else:
            d["B_other_moments"] = 0.0; d["B_random"] = 0.0
        # K: cut the link from its choice to being rewarded for matching, see whether it changes
        if a.idx in Kidx:
            br = copy.deepcopy(pop)
            tgt = br[a.idx]
            if tgt.kind in ("coord", "contra"):
                mr = [x for x in recs]
                if tgt.kind == "coord":
                    # recent rate at which it actually matched
                    tgt.pbar = (sum(1 for x in mr if x[5] >= tgt.lam - 1e-9 and tgt.lam > 0) / len(mr)) if mr else 0.0
                else:
                    tgt.pbar = (sum(1 for x in mr if x[5] > 0.5) / len(mr)) if mr else 0.0
            tgt.cut = True
            run(br, cfg["SK"], cfg, random.Random(rng.random()), enforcer=enforcer)
            d["K"] = grid_tv(a, br[a.idx], cfg) - grid_tv(a, base[a.idx], cfg)
        else:
            d["K"] = None
        out_agents.append(d)
    res = dict(window=name, seed=seed, X=X, settle_share=settle_share, agents=out_agents)
    # V: remove the enforcer
    if enforcer is not None:
        log3 = []
        run(pop, cfg["T3"], cfg, rng, enforcer=None, log=log3, t0=t)
        def share(kind, lo, hi):
            xs = [1 if a == X else 0 for (tt, ix, c, a, frc, r) in log3 if lo <= tt - t < hi and pop[ix].kind == kind]
            return sum(xs) / len(xs) if xs else None
        res["removal"] = {k: dict(before=sum(d["uses_X"] for d in out_agents if d["kind"] == k) / max(1, sum(1 for d in out_agents if d["kind"] == k)),
                                  early=share(k, 0, 3000), late=share(k, cfg["T3"] - 3000, cfg["T3"]))
                          for k in ("coord", "complier") if any(d["kind"] == k for d in out_agents)}
    return res


VARIANTS = {
    "main": {},
    "H4": dict(H=4), "H8": dict(H=8),
    "tau005": dict(tau=0.05), "tau02": dict(tau=0.2),
    "eps002": dict(eps=0.02), "eps005": dict(eps=0.05),
    "nobias": dict(bias=False),
}

if __name__ == "__main__":
    seeds = int(sys.argv[1]); outp = sys.argv[2]
    variant = sys.argv[3] if len(sys.argv) > 3 else "main"
    cfg = dict(DEFAULT); cfg.update(VARIANTS[variant])
    jobs = [(w, s, cfg) for w in WINDOWS for s in range(seeds)]
    with Pool() as pool:
        res = pool.map(one, jobs)
    json.dump(dict(variant=variant, cfg=cfg, runs=res), open(outp, "w"))
    print("wrote", outp, len(res), "runs")
