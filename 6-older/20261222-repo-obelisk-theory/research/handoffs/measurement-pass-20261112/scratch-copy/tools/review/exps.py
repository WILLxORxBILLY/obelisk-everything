#!/usr/bin/env python3
"""Reviewer experiments. Usage: python3 exps.py <group> <seeds> <K list>"""
import sys
import rsim
from rsim import actor, WINDOWS

N = 24


def S(rng):
    return rng.choice([0.03, 0.05, 0.10, 0.20])


def w_base(rng):
    W = {}
    W["b1 apathy"] = ([actor(sig=S(rng)) for _ in range(N)], {})
    W["b3 thin 5/24"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(5)] + [actor(sig=S(rng)) for _ in range(19)], {})
    W["b4 broad 24/24"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(N)], {})
    W["b5 conflict 12/12"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(12)] + [actor(gx=0.5, rx=-1, sig=S(rng)) for _ in range(12)], {})
    return W


def w_capacity(rng):
    W = {}
    # 1a: everyone holds A and B, routine activity on both, shared budget that binds
    W["1a hold A+B, shared budget 0.45"] = ([actor(gx=0.5, gy=0.5, bx=0.2, by=0.2, budget=0.45, sig=S(rng)) for _ in range(N)], {})
    W["1a' same, no budget (control)"] = ([actor(gx=0.5, gy=0.5, bx=0.2, by=0.2, sig=S(rng)) for _ in range(N)], {})
    # 1b: apathetic to A, routine A work, hold B, shared budget
    W["1b A-apathetic, hold B, budget 0.45"] = ([actor(gy=0.5, bx=0.2, by=0.2, budget=0.45, sig=S(rng)) for _ in range(N)], {})
    # 1c: hold A only, but B pushes draw attention: hold B too with large gain, tight budget
    W["1c hold A(0.5)+B(2.0), budget 0.3"] = ([actor(gx=0.5, gy=2.0, bx=0.15, by=0.15, budget=0.3, sig=S(rng)) for _ in range(N)], {})
    W["1d hold A, routine A work 0.2, B-push diverts 50% of A effort"] = ([actor(gx=0.5, bx=0.2, divert=0.5, sig=S(rng)) for _ in range(N)], {})
    W["1d' same, no diversion (control)"] = ([actor(gx=0.5, bx=0.2, sig=S(rng)) for _ in range(N)], {})
    W["1e A-apathetic, routine A work 0.2, B-push diverts 50%"] = ([actor(bx=0.2, divert=0.5, sig=S(rng)) for _ in range(N)], {})
    W["1f 5 hold A + 19 apathetic, all routine 0.2, divert 50%"] = ([actor(gx=0.5, bx=0.2, divert=0.5, sig=S(rng)) for _ in range(5)] + [actor(bx=0.2, divert=0.5, sig=S(rng)) for _ in range(19)], {})
    return W


def w_endo(rng):
    W = {}
    for p in (0.0, 0.8):
        for dirn, lab in ((1, "same"), (-1, "opp")):
            if p == 0.0 and dirn == -1: continue
            tag = f"p={p} {lab}" if p > 0 else "p=0 (random pushes)"
            W[f"2 apathy+drift {tag}"] = ([actor(sig=S(rng), drift=0.05) for _ in range(N)], dict(endo=p, endo_dir=dirn))
            W[f"2 support+drift {tag}"] = ([actor(gx=0.5, sig=S(rng), drift=0.05) for _ in range(N)], dict(endo=p, endo_dir=dirn))
    for p, dirn, lab in ((0.0, 1, "random"), (0.8, 1, "same"), (0.8, -1, "opp")):
        W[f"2' apathy, shared mood 0.05, p={p} {lab}"] = ([actor(sig=S(rng)) for _ in range(N)], dict(endo=p, endo_dir=dirn, cdrift=0.05))
        W[f"2' support, shared mood 0.05, p={p} {lab}"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(N)], dict(endo=p, endo_dir=dirn, cdrift=0.05))
    return W


def w_deadzone(rng):
    W = {}
    for dz in (0.0, 0.3, 0.6, 1.0):
        W[f"3 broad 24/24 dead zone {dz}"] = ([actor(gx=0.5, dz=dz, sig=S(rng)) for _ in range(N)], {})
        W[f"3 conflict 12/12 dead zone {dz}"] = ([actor(gx=0.5, dz=dz, sig=S(rng)) for _ in range(12)] + [actor(gx=0.5, rx=-1, dz=dz, sig=S(rng)) for _ in range(12)], {})
    return W


def w_posfb(rng):
    W = {}
    W["4 24 amplifiers g=-0.03 (G=-0.72)"] = ([actor(gx=-0.03, sig=S(rng)) for _ in range(N)], {})
    W["4 24 amplifiers g=-0.015 (G=-0.36)"] = ([actor(gx=-0.015, sig=S(rng)) for _ in range(N)], {})
    W["4 12 resist 0.5 + 12 amplify 0.5 (G=0)"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(12)] + [actor(gx=-0.5, sig=S(rng)) for _ in range(12)], {})
    W["4 12 resist 0.5 + 12 amplify 0.45 (G=+0.6)"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(12)] + [actor(gx=-0.45, sig=S(rng)) for _ in range(12)], {})
    return W


def w_driver(rng):
    W = {}
    W["5 broad support 24/24 (reference)"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(N)], dict(sham=0.5))
    W["5a apathy, arousal 3x at A, 1.5x at B"] = ([actor(sig=S(rng)) for _ in range(N)], dict(arx=3.0, ary=1.5, sham=0.5))
    W["5b apathy, signal-followers drv=-0.038"] = ([actor(drv=-0.038, sig=S(rng)) for _ in range(N)], dict(sham=0.5))
    W["5c apathy, signal-followers drv=+0.038"] = ([actor(drv=+0.038, sig=S(rng)) for _ in range(N)], dict(sham=0.5))
    return W


def w_noise(rng):
    W = {}
    gains = [0.05 + 0.95 * i / (N - 1) for i in range(N)]
    s = sum(gains); gains = [g * 12.0 / s for g in gains]   # total gain 12, as broad support
    W["6 graded gains, sig uncorrelated"] = ([actor(gx=g, sig=S(rng)) for g in gains], {})
    sigs = [0.03 + 0.17 * i / (N - 1) for i in range(N)]
    W["6 graded gains, sig rises with gain"] = ([actor(gx=g, sig=sg) for g, sg in zip(gains, sigs)], {})
    W["6 graded gains, sig falls with gain"] = ([actor(gx=g, sig=sg) for g, sg in zip(gains, reversed(sigs))], {})
    return W


def w_mask(rng):
    W = {}
    W["M 24 supporters (0.5)"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(N)], {})
    W["M enforcer(30) + 23 supporters (0.5)"] = ([actor(gx=30.0, sig=S(rng))] + [actor(gx=0.5, sig=S(rng)) for _ in range(23)], {})
    W["M 5 supporters (0.5) + 19 apathetic"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(5)] + [actor(sig=S(rng)) for _ in range(19)], {})
    return W


def w_big(rng):
    W = {}
    W["N=96 broad support (0.5 each)"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(96)], {})
    W["N=96, 24 supporters + 72 apathetic"] = ([actor(gx=0.5, sig=S(rng)) for _ in range(24)] + [actor(sig=S(rng)) for _ in range(72)], {})
    return W


for k, v in dict(base=w_base, capacity=w_capacity, endo=w_endo, deadzone=w_deadzone, posfb=w_posfb,
                 driver=w_driver, noise=w_noise, mask=w_mask, big=w_big).items():
    WINDOWS[k] = v

if __name__ == "__main__":
    grp = sys.argv[1]; seeds = int(sys.argv[2]); Ks = [int(k) for k in sys.argv[3].split(",")]
    keys = ("breadth", "breadth_unsigned", "absorbed_act", "absorbed_state", "excvar_mean")
    if grp == "driver": keys = keys + ("g_sham_sum",)
    res = rsim.run(grp, seeds, Ks, keys)
    if grp == "noise":
        # per-actor detection by gain rank at the largest K
        K = Ks[-1]
        for name, runs in res[K].items():
            thr = []
            print(name, "detection rate by gain rank (actor 0 lowest gain ... 23 highest), groups of 6:",
                  [round(sum(sum(r["det"][i] for i in range(j, j + 6)) for r in runs) / (6 * len(runs)), 2) for j in (0, 6, 12, 18)])
