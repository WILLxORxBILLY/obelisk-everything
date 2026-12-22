#!/usr/bin/env python3
"""Reviewer's generalisation of act_response_sim.py (same estimator, same constants, extra actor
rules and window options). Reviewer-written, scratch only.

Extra actor fields: dz (dead zone), bx/by (routine baseline activity on each channel),
budget (|tx|+|ty| capped, scaled jointly), drv (response to the signal accompanying an A-push:
target += drv * last A-push announced size while the signal lasts), drift (OU sd of a slow
personal fluctuation in real action).
Window options: endo (prob that an A-push sign follows the recent change in summed A action:
+1 same direction, -1 opposite), arx/ary (arousal multiplier at A / B pushes), sham (fraction of
A slots that carry the signal but no displacement).
"""
import math, random, sys, json
from multiprocessing import Pool

import os
ALPHA = float(os.environ.get("RS_ALPHA", "0.04")); SLOT = 300; EV_AT = 120; PRE = (-100, -1); POST = (60, 160)
SIG_ACT = 0.02; SIG_FAST = 0.30; AROUSAL_LEN = 200; SIGNAL_LEN = 200


def actor(gx=0.0, rx=1.0, gy=0.0, ry=1.0, cap=None, sig=0.05, copier=0.0, dz=0.0, bx=0.0, by=0.0,
          budget=None, drv=0.0, drift=0.0, divert=0.0):
    return dict(divert=divert, gx=gx, rx=rx, gy=gy, ry=ry, cap=cap, sig=sig, copier=copier, dz=dz, bx=bx, by=by,
                budget=budget, drv=drv, drift=drift)


_FC = {}
def fcrit(K, q=0.99865, draws=20000):
    """Upper q quantile of (chi2_K/K)/(chi2_K/K) by Monte Carlo (unsigned-route per-actor test)."""
    if K in _FC: return _FC[K]
    r = random.Random(7); g = r.gauss
    v = sorted((sum(g(0, 1) ** 2 for _ in range(K)) / sum(g(0, 1) ** 2 for _ in range(K))) for _ in range(draws))
    _FC[K] = v[int(q * draws)]
    return _FC[K]


def simulate(actors, K, rng, endo=0.0, endo_dir=1, arx=3.0, ary=3.0, sham=0.0, cdrift=0.0):
    n = len(actors)
    slots = ["x"] * K + ["y"] * K + ["p"] * K
    if sham > 0:
        slots += ["s"] * int(round(sham * K))
    rng.shuffle(slots)
    ox = [0.0] * n; oy = [0.0] * n; ax = [0.0] * n; ay = [0.0] * n
    dr = [0.0] * n
    d = e = x = y = 0.0
    arousal_until = -1; ar_level = 1.0
    signal_until = -1; signal_size = 0.0; ysig_until = -1
    holders = [i for i, a in enumerate(actors) if a["copier"] == 0.0 and (a["gx"] != 0 or a["gy"] != 0)]
    ema_f = ema_s = 0.0; cd = 0.0
    ev = []; pre_x = []; post_x = []; pre_y = []; post_y = []; pre_X = []; post_X = []
    gauss = rng.gauss
    for s_i, kind in enumerate(slots):
        base = s_i * SLOT; t_ev = base + EV_AT; size = 0.0
        prx = [0.0] * n; pox = [0.0] * n; pry = [0.0] * n; poy = [0.0] * n
        prX = poX = 0.0
        for t in range(base, base + SLOT):
            if t == t_ev:
                if kind in ("x", "s"):
                    size = rng.uniform(0.5, 1.5) * (1 if rng.random() < 0.5 else -1)
                    if kind == "x" and endo > 0 and rng.random() < endo:
                        trend = ema_f - ema_s
                        size = abs(size) * (endo_dir if trend > 0 else -endo_dir)
                    if abs(d) > 1.5: size = -abs(size) if d > 0 else abs(size)
                    if kind == "x": d += size
                    signal_until = t + SIGNAL_LEN; signal_size = size
                    arousal_until = t + AROUSAL_LEN; ar_level = arx
                elif kind == "y":
                    size = rng.uniform(0.5, 1.5) * (1 if rng.random() < 0.5 else -1)
                    if abs(e) > 1.5: size = -abs(size) if e > 0 else abs(size)
                    e += size; ysig_until = t + SIGNAL_LEN
                    arousal_until = t + AROUSAL_LEN; ar_level = ary
            ar = ar_level if t < arousal_until else 1.0
            sigon = signal_size if t < signal_until else 0.0
            mhx = sum(ax[i] for i in holders) / len(holders) if holders else 0.0
            mhy = sum(ay[i] for i in holders) / len(holders) if holders else 0.0
            xprev, yprev = x, y
            rel = t - t_ev
            in_pre = PRE[0] <= rel <= PRE[1]; in_post = POST[0] <= rel <= POST[1]
            totx = toty = 0.0
            if cdrift > 0: cd += -cd / 150.0 + cdrift * math.sqrt(2 / 150.0) * gauss(0, 1)
            for i in range(n):
                a = actors[i]
                if a["copier"] > 0.0:
                    tx = a["copier"] * mhx; ty = a["copier"] * mhy
                else:
                    ex = a["rx"] - xprev; ey = a["ry"] - yprev
                    if a["dz"] > 0:
                        ex = math.copysign(max(abs(ex) - a["dz"], 0.0), ex)
                        ey = math.copysign(max(abs(ey) - a["dz"], 0.0), ey)
                    tx = a["gx"] * ex; ty = a["gy"] * ey
                tx += a["bx"] + a["drv"] * sigon; ty += a["by"]
                if a["divert"] > 0 and t < ysig_until: tx *= (1 - a["divert"])
                b = a["budget"]
                if b is not None:
                    s = abs(tx) + abs(ty)
                    if s > b: tx *= b / s; ty *= b / s
                o = ox[i] + ALPHA * (tx - ox[i]); p = oy[i] + ALPHA * (ty - oy[i])
                c = a["cap"]
                if c is not None:
                    o = max(-c, min(c, o)); p = max(-c, min(c, p))
                ox[i] = o; oy[i] = p
                if a["drift"] > 0:
                    dr[i] += -dr[i] / 150.0 + a["drift"] * math.sqrt(2 / 150.0) * gauss(0, 1)
                rx_ = o + dr[i] + cd + SIG_ACT * gauss(0, 1); ry_ = p + SIG_ACT * gauss(0, 1)
                ax[i] = rx_; ay[i] = ry_
                totx += rx_; toty += ry_
                if in_pre or in_post:
                    obx = rx_ + a["sig"] * ar * gauss(0, 1); oby = ry_ + a["sig"] * ar * gauss(0, 1)
                    if in_pre: prx[i] += obx; pry[i] += oby
                    else: pox[i] += obx; poy[i] += oby
            ema_f += (totx - ema_f) / 50.0; ema_s += (totx - ema_s) / 1000.0
            x = totx + d + SIG_FAST * gauss(0, 1); y = toty + e + SIG_FAST * gauss(0, 1)
            if in_pre: prX += x
            elif in_post: poX += x
        npre = PRE[1] - PRE[0] + 1; npost = POST[1] - POST[0] + 1
        ev.append((kind, size))
        pre_x.append([v / npre for v in prx]); post_x.append([v / npost for v in pox])
        pre_y.append([v / npre for v in pry]); post_y.append([v / npost for v in poy])
        pre_X.append(prX / npre); post_X.append(poX / npost)

    out = {}
    own = [k for k, (kd, _) in enumerate(ev) if kd == "x"]
    other = [k for k, (kd, _) in enumerate(ev) if kd == "y"]
    shamk = [k for k, (kd, _) in enumerate(ev) if kd == "s"]
    S2 = sum(ev[k][1] ** 2 for k in own)
    F = fcrit(len(own))
    br = bru = 0; sum_g = 0.0; exc = 0.0; gs = []; gsh = []; det = []
    for i in range(n):
        dl = lambda k: post_x[k][i] - pre_x[k][i]
        g = sum(dl(k) * ev[k][1] for k in own) / S2
        v_pl = sum(dl(k) ** 2 for k in other) / len(other)
        v_own = sum(dl(k) ** 2 for k in own) / len(own)
        hit = abs(g) / math.sqrt(v_pl / S2) > 3; det.append(1 if hit else 0)
        if hit: br += 1
        if v_own / v_pl > F: bru += 1
        sum_g += g; exc += (v_own - v_pl); gs.append(g)
        if shamk:
            gsh.append(sum(dl(k) * ev[k][1] for k in shamk) / sum(ev[k][1] ** 2 for k in shamk))
    dX = lambda k: post_X[k] - pre_X[k]
    out["breadth"] = br / n
    out["breadth_unsigned"] = bru / n
    out["absorbed_act"] = -sum_g
    out["absorbed_state"] = 1.0 - sum(dX(k) * ev[k][1] for k in own) / S2
    out["excvar_mean"] = exc / n
    out["g"] = gs; out["det"] = det
    out["g_sham_sum"] = -sum(gsh) if gsh else None
    return out


def ms(v):
    m = sum(v) / len(v); s = math.sqrt(sum((a - m) ** 2 for a in v) / max(1, len(v) - 1)); return m, s


def run(windows_fn, seeds, Ks, keys=("breadth", "breadth_unsigned", "absorbed_act", "absorbed_state", "excvar_mean")):
    jobs = [(windows_fn, 1000 + s, K) for K in Ks for s in range(seeds)]
    with Pool() as pool:
        res = pool.map(_job, jobs)
    by = {}
    for K, r in res:
        by.setdefault(K, []).append(r)
    allres = {}
    for K in Ks:
        print(f"\n== K={K}, {seeds} seeds ==")
        print(f"{'window':52s} " + " ".join(f"{k:>16s}" for k in keys))
        allres[K] = {}
        for name in by[K][0]:
            row = []
            for k in keys:
                vals = [r[name][k] for r in by[K] if r[name].get(k) is not None]
                if not vals: row.append("      n/a       "); continue
                m, s = ms(vals)
                fmt = f"{m:.3f}+-{s:.3f}" if k == "excvar_mean" and abs(m) < 0.1 else f"{m:.2f}+-{s:.2f}"
                row.append(fmt.rjust(16))
            allres[K][name] = [r[name] for r in by[K]]
            print(f"{name:52s} " + " ".join(row))
    return allres


def _job(args):
    wfn, seed, K = args
    rng = random.Random(seed)
    W = WINDOWS[wfn](rng)
    return K, {name: simulate(acts, K, rng, **opts) for name, (acts, opts) in W.items()}


WINDOWS = {}
