#!/usr/bin/env python3
"""Synthetic known-answer check for the "activation by response" estimator.

Agent-written, 2026-11-11. Declared synthetic system; no real data. Pure standard library.

Two variables: X (the system's standing with respect to statement A; A's own value is +1)
and Y (standing with respect to a comparison statement B). Each is the sum of what the actors
do on it, plus an outside push (the disturbance), plus fast noise nobody can cancel.
Each actor has, per variable, a gain (how hard it pulls the variable toward its own
reference value) and a reference value (+1 = for, -1 = against). Gain 0 = apathy.
We then pretend not to know the gains and try to recover "how strongly does A figure in
what the actors do" from the action records and the dated outside pushes alone.
"""
import math, random, sys, json
from multiprocessing import Pool

N = 24
ALPHA = 0.04          # how fast an actor's output moves toward its target each step
SLOT = 300            # steps per event slot
EV_AT = 120           # event position inside a slot
PRE = (-100, -1)      # window before the event
POST = (60, 160)      # window after the event (after settling)
SIG_ACT = 0.02        # real action noise (does move the variable)
SIG_FAST = 0.30       # fast outside noise on each variable (cannot be cancelled)
AROUSAL = 3.0         # unrelated activity is this many times noisier after ANY event
AROUSAL_LEN = 200


def actor(gx=0.0, rx=1.0, gy=0.0, ry=1.0, cap=None, sig=0.05, copier=0.0):
    return dict(gx=gx, rx=rx, gy=gy, ry=ry, cap=cap, sig=sig, copier=copier)


def windows(rng):
    """Named windows with hand-set ground truth."""
    def sig():
        return rng.choice([0.03, 0.05, 0.10, 0.20])   # unrelated busyness differs by actor
    W = {}
    W["1 apathy (nobody holds A)"] = [actor(sig=sig()) for _ in range(N)]
    W["2 one enforcer, rest apathetic"] = [actor(gx=30.0, sig=sig())] + [actor(sig=sig()) for _ in range(N - 1)]
    W["3 thin support (5 of 24)"] = [actor(gx=0.5, sig=sig()) for _ in range(5)] + [actor(sig=sig()) for _ in range(N - 5)]
    W["4 broad support (24 of 24)"] = [actor(gx=0.5, sig=sig()) for _ in range(N)]
    W["5 conflict (12 for, 12 against)"] = [actor(gx=0.5, rx=1.0, sig=sig()) for _ in range(12)] + \
                                           [actor(gx=0.5, rx=-1.0, sig=sig()) for _ in range(12)]
    W["6 broad opposition (19 against, 5 for)"] = [actor(gx=0.5, rx=-1.0, sig=sig()) for _ in range(19)] + \
                                                  [actor(gx=0.5, rx=1.0, sig=sig()) for _ in range(5)]
    W["7 conflict, everyone at full stretch"] = [actor(gx=0.5, rx=1.0, cap=0.1, sig=sig()) for _ in range(12)] + \
                                                [actor(gx=0.5, rx=-1.0, cap=0.1, sig=sig()) for _ in range(12)]
    W["8 five holders, 19 who copy them"] = [actor(gx=2.4, sig=sig()) for _ in range(5)] + \
                                            [actor(copier=0.5, sig=sig()) for _ in range(N - 5)]
    W["9 nobody holds A, all hold B"] = [actor(gy=0.5, sig=sig()) for _ in range(N)]
    W["10 broad but weak (24 of 24, gain 0.1)"] = [actor(gx=0.1, sig=sig()) for _ in range(N)]
    return W


def simulate(actors, K, rng):
    n = len(actors)
    slots = ["x"] * K + ["y"] * K + ["p"] * K
    rng.shuffle(slots)
    T = SLOT * len(slots)
    ox = [0.0] * n; oy = [0.0] * n          # outputs on X and Y
    ax = [0.0] * n; ay = [0.0] * n          # real actions (output + small real noise)
    d = 0.0; e = 0.0
    x = 0.0; y = 0.0
    arousal_until = -1
    holders = [i for i, a in enumerate(actors) if a["copier"] == 0.0 and (a["gx"] > 0 or a["gy"] > 0)]
    # per event records
    ev = []            # (kind, size)
    pre_x = []; post_x = []; pre_y = []; post_y = []       # per event: list over actors of summed observed action
    pre_X = []; post_X = []; pre_Y = []; post_Y = []       # the variables themselves
    # running sums for correlations on the A channel (every 5th step)
    sx = sd_ = sxx = sdd = 0.0; cnt = 0
    sa = [0.0] * n; saa = [0.0] * n; sxa = [0.0] * n; sda = [0.0] * n
    absx1 = 0.0; effort = [0.0] * n
    gauss = rng.gauss
    for s_i, kind in enumerate(slots):
        base = s_i * SLOT
        t_ev = base + EV_AT
        size = 0.0
        prx = [0.0] * n; pox = [0.0] * n; pry = [0.0] * n; poy = [0.0] * n
        prX = poX = prY = poY = 0.0
        for t in range(base, base + SLOT):
            if t == t_ev:
                if kind == "x":
                    size = rng.uniform(0.5, 1.5) * (1 if rng.random() < 0.5 else -1)
                    if abs(d) > 1.5: size = -abs(size) if d > 0 else abs(size)
                    d += size
                elif kind == "y":
                    size = rng.uniform(0.5, 1.5) * (1 if rng.random() < 0.5 else -1)
                    if abs(e) > 1.5: size = -abs(size) if e > 0 else abs(size)
                    e += size
                if kind in ("x", "y"):
                    arousal_until = t + AROUSAL_LEN
            ar = AROUSAL if t < arousal_until else 1.0
            mhx = sum(ax[i] for i in holders) / len(holders) if holders else 0.0
            mhy = sum(ay[i] for i in holders) / len(holders) if holders else 0.0
            xprev, yprev = x, y
            rel = t - t_ev
            in_pre = PRE[0] <= rel <= PRE[1]
            in_post = POST[0] <= rel <= POST[1]
            totx = toty = 0.0
            for i in range(n):
                a = actors[i]
                if a["copier"] > 0.0:
                    tx = a["copier"] * mhx; ty = a["copier"] * mhy
                else:
                    tx = a["gx"] * (a["rx"] - xprev); ty = a["gy"] * (a["ry"] - yprev)
                o = ox[i] + ALPHA * (tx - ox[i]); p = oy[i] + ALPHA * (ty - oy[i])
                c = a["cap"]
                if c is not None:
                    o = max(-c, min(c, o)); p = max(-c, min(c, p))
                ox[i] = o; oy[i] = p
                rx_ = o + SIG_ACT * gauss(0, 1); ry_ = p + SIG_ACT * gauss(0, 1)
                ax[i] = rx_; ay[i] = ry_
                totx += rx_; toty += ry_
                if in_pre or in_post or t % 5 == 0:
                    obx = rx_ + a["sig"] * ar * gauss(0, 1)
                    oby = ry_ + a["sig"] * ar * gauss(0, 1)
                    if in_pre: prx[i] += obx; pry[i] += oby
                    elif in_post: pox[i] += obx; poy[i] += oby
                    if t % 5 == 0:
                        sa[i] += obx; saa[i] += obx * obx
                        sxa[i] += obx * xprev; sda[i] += obx * d
                        effort[i] += abs(obx)
            x = totx + d + SIG_FAST * gauss(0, 1)
            y = toty + e + SIG_FAST * gauss(0, 1)
            if in_pre: prX += x; prY += y
            elif in_post: poX += x; poY += y
            if t % 5 == 0:
                sx += xprev; sxx += xprev * xprev; sd_ += d; sdd += d * d; cnt += 1
                absx1 += abs(x - 1.0)
        npre = PRE[1] - PRE[0] + 1; npost = POST[1] - POST[0] + 1
        ev.append((kind, size))
        pre_x.append([v / npre for v in prx]); post_x.append([v / npost for v in pox])
        pre_y.append([v / npre for v in pry]); post_y.append([v / npost for v in poy])
        pre_X.append(prX / npre); post_X.append(poX / npost)
        pre_Y.append(prY / npre); post_Y.append(poY / npost)

    def corr(sab, sa_, sb, saa_, sbb):
        va = saa_ / cnt - (sa_ / cnt) ** 2; vb = sbb / cnt - (sb / cnt) ** 2
        if va <= 1e-15 or vb <= 1e-15: return 0.0
        return (sab / cnt - sa_ / cnt * sb / cnt) / math.sqrt(va * vb)

    out = {}
    out["dist_from_A"] = absx1 / cnt                                    # compliance comparator (low = compliant)
    out["effort"] = sum(effort) / cnt / n                               # level of action, comparator
    out["corr_state_action"] = sum(abs(corr(sxa[i], sa[i], sx, saa[i], sxx)) for i in range(n)) / n
    out["corr_push_action"] = sum(abs(corr(sda[i], sa[i], sd_, saa[i], sdd)) for i in range(n)) / n
    for ch, pre, post, preV, postV in (("x", pre_x, post_x, pre_X, post_X), ("y", pre_y, post_y, pre_Y, post_Y)):
        own = [k for k, (kind, _) in enumerate(ev) if kind == ch]
        other = [k for k, (kind, _) in enumerate(ev) if kind in ("x", "y") and kind != ch]
        pseudo = [k for k, (kind, _) in enumerate(ev) if kind == "p"]
        S2 = sum(ev[k][1] ** 2 for k in own)
        breadth_pl = breadth_ps = 0
        sum_g = 0.0; sum_abs = 0.0; mean_std = 0.0; mean_e2 = 0.0; mean_e2_raw = 0.0; gl = []; zl = []
        for i in range(n):
            dl = lambda k: post[k][i] - pre[k][i]
            g = sum(dl(k) * ev[k][1] for k in own) / S2
            odd = own[0::2]; even = own[1::2]
            g1 = sum(dl(k) * ev[k][1] for k in odd) / sum(ev[k][1] ** 2 for k in odd)
            g2 = sum(dl(k) * ev[k][1] for k in even) / sum(ev[k][1] ** 2 for k in even)
            v_ps = sum(dl(k) ** 2 for k in pseudo) / len(pseudo)        # usual fluctuation, quiet times
            v_pl = sum(dl(k) ** 2 for k in other) / len(other)          # fluctuation at comparison events
            v_own = sum(dl(k) ** 2 for k in own) / len(own)
            if abs(g) / math.sqrt(v_pl / S2) > 3: breadth_pl += 1
            if abs(g) / math.sqrt(v_ps / S2) > 3: breadth_ps += 1
            sum_g += g; gl.append(g); zl.append(abs(g) / math.sqrt(v_pl / S2))
            sum_abs += math.sqrt(max(g1 * g2, 0.0))
            mean_std += g1 * g2 * (S2 / len(own)) / v_ps
            mean_e2 += (v_own - v_pl) / v_ps
            mean_e2_raw += (v_own - v_ps) / v_ps
        dX = lambda k: postV[k] - preV[k]
        slope_state = sum(dX(k) * ev[k][1] for k in own) / S2
        out[ch] = dict(
            breadth=breadth_pl / n, breadth_quiet_null=breadth_ps / n,
            absorbed_from_actions=-sum_g, absorbed_from_state=1.0 - slope_state,
            sum_abs_gain=sum_abs, mean_std_sq=mean_std / n,
            excess_var=mean_e2 / n, excess_var_no_placebo=mean_e2_raw / n, g=gl, z=zl, slope_state=slope_state)
    return out


def job(args):
    seed, K = args
    rng = random.Random(seed)
    W = windows(rng)
    return K, {name: simulate(acts, K, rng) for name, acts in W.items()}


def ms(vals):
    m = sum(vals) / len(vals)
    s = math.sqrt(sum((v - m) ** 2 for v in vals) / max(1, len(vals) - 1))
    return m, s


if __name__ == "__main__":
    seeds = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    Ks = [int(k) for k in sys.argv[2].split(",")] if len(sys.argv) > 2 else [6, 12, 24]
    outpath = sys.argv[3] if len(sys.argv) > 3 else None
    jobs = [(1000 + s, K) for K in Ks for s in range(seeds)]
    with Pool() as pool:
        res = pool.map(job, jobs)
    byK = {}
    for K, r in res:
        byK.setdefault(K, []).append(r)
    summary = {}
    for K in Ks:
        runs = byK[K]
        print(f"\n===== K = {K} outside pushes per window, {len(runs)} seeds (mean +- sd across seeds) =====")
        print(f"{'window':42s} {'breadth':>11s} {'absorbed(act)':>14s} {'absorbed(state)':>15s} {'sum|gain|':>11s} {'std sq':>13s} {'exc.var':>11s} {'exc.var noPl':>12s} | {'dist A':>10s} {'effort':>10s} {'|r| state':>9s} {'|r| push':>9s} | {'B breadth':>9s} {'B absorbed':>10s} {'brd quietnull':>13s}")
        summary[K] = {}
        for name in runs[0]:
            def col(f):
                return ms([f(r[name]) for r in runs])
            cols = [col(lambda r: r["x"]["breadth"]), col(lambda r: r["x"]["absorbed_from_actions"]),
                    col(lambda r: r["x"]["absorbed_from_state"]), col(lambda r: r["x"]["sum_abs_gain"]),
                    col(lambda r: r["x"]["mean_std_sq"]), col(lambda r: r["x"]["excess_var"]),
                    col(lambda r: r["x"]["excess_var_no_placebo"]),
                    col(lambda r: r["dist_from_A"]), col(lambda r: r["effort"]),
                    col(lambda r: r["corr_state_action"]), col(lambda r: r["corr_push_action"]),
                    col(lambda r: r["y"]["breadth"]), col(lambda r: r["y"]["absorbed_from_actions"]),
                    col(lambda r: r["x"]["breadth_quiet_null"])]
            summary[K][name] = cols
            f = lambda c, w: f"{c[0]:.2f}+-{c[1]:.2f}".rjust(w)
            print(f"{name:42s} {f(cols[0],11)} {f(cols[1],14)} {f(cols[2],15)} {f(cols[3],11)} {f(cols[4],13)} {f(cols[5],11)} {f(cols[6],12)} | {f(cols[7],10)} {f(cols[8],10)} {f(cols[9],9)} {f(cols[10],9)} | {f(cols[11],9)} {f(cols[12],10)} {f(cols[13],13)}")
    if outpath:
        with open(outpath, "w") as fh:
            json.dump({str(K): v for K, v in summary.items()}, fh, indent=1)
