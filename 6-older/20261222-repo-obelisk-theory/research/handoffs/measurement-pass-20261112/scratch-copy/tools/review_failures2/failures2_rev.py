#!/usr/bin/env python3
"""'Count the failures', repaired run (agent-written, 2026-11-11). Declared synthetic system.
Fixed in advance: notes/FAILURES2-PRESTATED.md (written before this file).

Usage: python3 failures2.py <out.json> [mechanics_test]
"""
import sys, json, random, zlib
from multiprocessing import Pool
import rung1_final as R

NW = R.NW
T_SETTLE, T_ADAPT, T_CH, T_REC = 20000, 10000, 60000, 4000
BIN_CH, BIN_REC = 5000, 50

_orig_payoff = R.own_payoff


def payoff2(ag, a, b):
    """Coordinator's goal in this experiment. ag.private = the group's settled name (None while settling);
    ag.pbar = how much more matching on the rival name pays (0 or 0.5); rival = next name after the group's."""
    if ag.kind != "coord":
        return _orig_payoff(ag, a, b)
    m = 1.0 if a == b else 0.0
    X = ag.private
    if X is None:
        return ag.lam * m
    if a == (X + 1) % NW:
        m *= (1.0 + ag.pbar)
    return ag.lam * m + (1.0 - ag.lam) * (1.0 if a == X else 0.0)


R.own_payoff = payoff2          # policy() and reward() in rung1_final look this name up at call time

CONDITIONS = [(fam, lam, g) for fam in ("habit", "plan") for lam in (1.0, 0.8, 0.65) for g in (0.0, 0.5)]
SUB = (0, 2, 3); SUB_SEEDS = 40
SUP = tuple(range(4, 21)); SUP_SEEDS = 16


def one(args):
    fam, lam, g, m, seed, over, tag = args
    cfg = dict(R.DEFAULT); cfg.update(over)
    ts = cfg.get("tscale", 1)
    T_SETTLE, T_ADAPT, T_CH, T_REC = 20000*ts, 10000*ts, 60000*ts, 4000
    BIN_CH = 5000*ts
    rng = random.Random(zlib.crc32(f"rev|{tag}|{fam}|{lam}|{g}|{m}|{seed}".encode()))
    N = cfg["N"]
    pop = []
    for i in range(N):
        a = R.Agent("coord", cfg["H"], lam=lam, private=None)
        a.idx = i; a.mode = fam
        pop.append(a)
    minority = set(rng.sample(range(N), m))
    out = dict(fam=fam, lam=lam, g=g, m=m, seed=seed)
    X = None; Y = None; forcing = False
    cnt = [0] * NW; tail = [0] * NW
    ch_bins = []; rec_bins = []
    t_adapt = T_SETTLE; t_ch = T_SETTLE + T_ADAPT; t_rec = t_ch + T_CH
    for t in range(t_rec + T_REC):
        if t == t_adapt:
            X = max(range(NW), key=lambda a_: tail[a_])
            out["settle_share"] = tail[X] / max(1, sum(tail)); out["X"] = X
            Y = (X + 1) % NW
            for a in pop:                      # the pull and the rival's bonus are switched on now
                a.private = X; a.pbar = g
        if t == t_ch:
            forcing = True; cnt = [0] * NW
        if t == t_rec:
            forcing = False; cnt = [0] * NW
        i = rng.randrange(N); j = rng.randrange(N - 1)
        if j >= i:
            j += 1
        A = pop[i]; B = pop[j]
        fA = R.feats_from_counts(R.counts(A.mem)); fB = R.feats_from_counts(R.counts(B.mem))
        aA = Y if (forcing and i in minority) else R.draw(R.policy(A, fA, cfg), rng)
        aB = Y if (forcing and j in minority) else R.draw(R.policy(B, fB, cfg), rng)
        R.learn(A, fA, aA, R.reward(A, aA, aB, B, cfg, rng), cfg, aB)
        R.learn(B, fB, aB, R.reward(B, aB, aA, A, cfg, rng), cfg, aA)
        A.mem.append(aB); B.mem.append(aA)
        if not (forcing and i in minority) and i not in minority:
            cnt[aA] += 1
        if j not in minority:
            cnt[aB] += 1
        if t < t_adapt:
            if t >= t_adapt - 5000*ts:
                if i not in minority: tail[aA] += 1
                if j not in minority: tail[aB] += 1
        elif t < t_ch:
            pass
        elif t < t_rec:
            if (t - t_ch + 1) % BIN_CH == 0:
                ch_bins.append(cnt); cnt = [0] * NW
        else:
            if (t - t_rec + 1) % BIN_REC == 0:
                rec_bins.append(cnt); cnt = [0] * NW
    Z = (X + 2) % NW
    out["ch"] = [[b[X], b[Y], b[Z]] for b in ch_bins]      # per 5,000 meetings: original, rival, third
    out["rec"] = [[b[X], b[Y], b[Z]] for b in rec_bins]    # per 50 meetings after release
    return out


def jobs_all():
    js = []
    for (fam, lam, g) in CONDITIONS:
        for m in SUB:
            js += [(fam, lam, g, m, s) for s in range(SUB_SEEDS)]
        for m in SUP:
            js += [(fam, lam, g, m, s) for s in range(SUP_SEEDS)]
    return js


if __name__ == "__main__":
    outp = sys.argv[1]
    if len(sys.argv) > 2:      # mechanics test on a condition that is NOT one of the twelve
        js = [("plan", 0.9, 0.2, m, s) for m in (0, 3) for s in range(2)]
    else:
        js = jobs_all()
    with Pool() as pool:
        res = pool.map(one, js, chunksize=4)
    json.dump(res, open(outp, "w"))
    print("wrote", outp, len(res), "runs")
