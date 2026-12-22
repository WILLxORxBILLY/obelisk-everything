#!/usr/bin/env python3
"""Exploratory follow-up to rung 1 (agent-written, 2026-11-11; NOT pre-stated; hypothesis formed after
seeing the main results).

Question: does a group that still tracks its name (after a turbulent history) lose the name to a
committed minority more easily, or less easily, than a group that has hardened into habit?

For each kind of learner (habit, plan), history (quiet, turbulent) and minority size m, settle a group
of 24 coordinators, measure how much they answer what they observe (P-anywhere), then turn m of them
into agents that always use a rival name, and record how many of the remaining coordinators' choices
still use the original name at the end.
Usage: python3 rung1_followup.py <seeds> <out.json>
"""
import sys, json, random, zlib
from multiprocessing import Pool
import rung1_final as R


def job(args):
    fam, turb, m, seed = args
    cfg = dict(R.DEFAULT)
    rng = random.Random(zlib.crc32(f"{fam}|{turb}|{m}|{seed}".encode()))
    pop = [R.Agent("coord", cfg["H"]) for _ in range(cfg["N"])]
    for i, a in enumerate(pop):
        a.idx = i; a.mode = fam
    log1 = []
    t = R.run(pop, cfg["T1"], cfg, rng, log=log1, storms=turb)
    tail = [rec[3] for rec in log1 if rec[0] >= cfg["T1"] - 3000]
    cnt = [tail.count(a) for a in range(R.NW)]
    X = max(range(R.NW), key=lambda a: cnt[a])
    rival = rng.choice([a for a in range(R.NW) if a != X])
    p_any = sum(R.P_anywhere(a, cfg) for a in pop) / len(pop)
    conv = set()
    for a in rng.sample(pop, m):
        a.kind = "private"; a.private = rival; conv.add(a.idx)
    log2 = []
    T2 = 40000
    R.run(pop, T2, cfg, rng, log=log2, t0=t)
    def share(lo, hi):
        xs = [1 if rec[3] == X else 0 for rec in log2 if lo <= rec[0] - t < hi and rec[1] not in conv]
        return sum(xs) / len(xs) if xs else None
    # first time the remaining coordinators' use of the original name drops below one half
    flip = None
    step = 1000
    for lo in range(0, T2, step):
        s = share(lo, lo + step)
        if s is not None and s < 0.5:
            flip = lo; break
    return dict(fam=fam, turb=turb, m=m, seed=seed, settled=cnt[X] / sum(cnt), p_any=p_any,
                end_share=share(T2 - 5000, T2), flip_at=flip)


if __name__ == "__main__":
    seeds = int(sys.argv[1]); outp = sys.argv[2]
    jobs = [(fam, turb, m, s) for fam in ("habit", "plan") for turb in (False, True)
            for m in (2, 4, 6, 8, 10) for s in range(seeds)]
    with Pool() as pool:
        res = pool.map(job, jobs)
    json.dump(res, open(outp, "w"))
    print(f"{'kind':6s} {'history':10s} {'answers what it observes':>26s} | share of remaining coordinators still using the original name, by minority size")
    print(" " * 46 + "".join(f"{m:>3d} of 24      " for m in (2, 4, 6, 8, 10)))
    for fam in ("habit", "plan"):
        for turb in (False, True):
            g = [r for r in res if r["fam"] == fam and r["turb"] == turb]
            pa = sum(r["p_any"] for r in g) / len(g)
            row = ""
            for m in (2, 4, 6, 8, 10):
                gm = [r for r in g if r["m"] == m]
                es = sum(r["end_share"] for r in gm) / len(gm)
                fl = sum(1 for r in gm if r["end_share"] < 0.5) / len(gm)
                row += f"{es:5.2f} ({fl:4.0%} lost) "
            print(f"{fam:6s} {'turbulent' if turb else 'quiet':10s} {pa:26.3f} | {row}")
