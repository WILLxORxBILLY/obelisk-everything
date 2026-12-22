#!/usr/bin/env python3
"""'Count the failures' on the bench (agent-written, 2026-11-11). Declared synthetic system.
What is fixed in advance: notes/FAILURES-PRESTATED.md (written before this file).

A group of 24 coordinators settles on a name. A fixed set of m agents is then made to use a rival
name for a long stretch and afterwards let go. Only the unforced agents' choices are counted.

Usage: python3 failures.py run <out.json> [mechanics_test]
"""
import sys, json, random, zlib, math
from multiprocessing import Pool
import rung1_final as R

NW = R.NW
T_SETTLE, T_CH, T_REC = 20000, 60000, 10000
MEASURE_FROM = 15000            # measure the last 45,000 meetings of the challenge
BIN_CH, BIN_REC = 5000, 500

CONDITIONS = [(fam, lam, tau) for fam in ("habit", "plan")
              for (lam, tau) in ((1.0, 0.1), (0.95, 0.1), (0.90, 0.1), (0.85, 0.1), (1.0, 0.05), (1.0, 0.2))]
SUB = (0, 1, 2, 3); SUB_SEEDS = 30
SUP = (4, 5, 6, 7, 8, 9, 10, 12, 14, 16, 18, 20); SUP_SEEDS = 8


def one(args):
    fam, lam, tau, m, seed = args
    cfg = dict(R.DEFAULT); cfg["tau"] = tau
    rng = random.Random(zlib.crc32(f"{fam}|{lam}|{tau}|{m}|{seed}".encode()))
    N = cfg["N"]
    pop = []
    for i in range(N):
        a = R.Agent("coord", cfg["H"], lam=lam, private=(0 if lam < 1.0 else None))
        a.idx = i; a.mode = fam
        pop.append(a)
    minority = set(rng.sample(range(N), m))
    cnt = [0] * NW                       # unforced agents' choices, current bin
    X = None; Y = None
    forcing = False
    out = dict(fam=fam, lam=lam, tau=tau, m=m, seed=seed)
    ch_bins = []; rec_bins = []
    settle_tail = [0] * NW
    T_total = T_SETTLE + T_CH + T_REC
    for t in range(T_total):
        if t == T_SETTLE:
            X = max(range(NW), key=lambda a_: settle_tail[a_])
            out["settle_share"] = settle_tail[X] / max(1, sum(settle_tail))
            Y = (X + 1) % NW
            out["X"] = X
            forcing = True; cnt = [0] * NW
        if t == T_SETTLE + T_CH:
            forcing = False; cnt = [0] * NW
        i = rng.randrange(N); j = rng.randrange(N - 1)
        if j >= i:
            j += 1
        A = pop[i]; B = pop[j]
        cA = R.counts(A.mem); fA = R.feats_from_counts(cA)
        cB = R.counts(B.mem); fB = R.feats_from_counts(cB)
        aA = Y if (forcing and i in minority) else R.draw(R.policy(A, fA, cfg), rng)
        aB = Y if (forcing and j in minority) else R.draw(R.policy(B, fB, cfg), rng)
        R.learn(A, fA, aA, R.reward(A, aA, aB, B, cfg, rng), cfg, aB)
        R.learn(B, fB, aB, R.reward(B, aB, aA, A, cfg, rng), cfg, aA)
        A.mem.append(aB); B.mem.append(aA)
        if i not in minority:
            cnt[aA] += 1
        if j not in minority:
            cnt[aB] += 1
        if t < T_SETTLE:
            if t >= T_SETTLE - 5000:
                if i not in minority: settle_tail[aA] += 1
                if j not in minority: settle_tail[aB] += 1
        elif t < T_SETTLE + T_CH:
            if (t - T_SETTLE + 1) % BIN_CH == 0:
                ch_bins.append(cnt); cnt = [0] * NW
        else:
            if (t - T_SETTLE - T_CH + 1) % BIN_REC == 0:
                rec_bins.append(cnt); cnt = [0] * NW
    Z = (X + 2) % NW
    out["ch"] = [[b[X], b[Y], b[Z]] for b in ch_bins]          # per 5,000 meetings: original, rival, third
    out["rec"] = [[b[X], b[Y], b[Z]] for b in rec_bins]        # per 500 meetings after release
    return out


def jobs_all():
    js = []
    for (fam, lam, tau) in CONDITIONS:
        for m in SUB:
            js += [(fam, lam, tau, m, s) for s in range(SUB_SEEDS)]
        for m in SUP:
            js += [(fam, lam, tau, m, s) for s in range(SUP_SEEDS)]
    return js


if __name__ == "__main__":
    outp = sys.argv[2]
    if len(sys.argv) > 3:      # mechanics test on a condition that is NOT one of the twelve
        js = [("habit", 0.97, 0.15, m, s) for m in (0, 2) for s in range(2)]
    else:
        js = jobs_all()
    with Pool() as pool:
        res = pool.map(one, js, chunksize=4)
    json.dump(res, open(outp, "w"))
    print("wrote", outp, len(res), "runs")
