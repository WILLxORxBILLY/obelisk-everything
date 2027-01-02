# SPDX-License-Identifier: MIT
"""Pairwise reader simulation, version 2 (tracker #50, #58), after starscream's review (review.md).
Standard library only; deterministic seeds. The declared system is predictions-v2.md section 1; this
docstring summarises it. A simulation mapping, never a theory default.

Changes from v1, by review finding:
  F1  the fit never uses s: probit in the comparator's own units, positions with an empirical-Bayes
      prior N(mu, tau^2) (mu, tau estimated; diagonal Laplace variance), order effect beta ~ N(0, 1).
  F2  the protocol's pins are simulated and pinned replicate errors reported (like with like).
  F5  odd pools (31, 61); two-anchor pin (A0 at 0, A1 at 0.8 with a 4-step present-reader target);
      regression pin corrected for the error in the positions (reliability from the two runs).
  F6  no pair is compared twice within a run: random arm = random round robin (circle method; odd
      pools sit one item out per round); adaptive arm = Swiss without repeats (sit out if none left).
  F7  display order by a fair coin; a tenth of pairs asked again swapped (excluded from the fit);
      length-preferring and always-first comparators; frozen length and order stops.

Usage:
  python3 pairwise_sim_v2.py              full run; writes pairwise_sim_v2_report.json
  python3 pairwise_sim_v2.py --selftest   checks only; prints no error figure
  python3 pairwise_sim_v2.py --timing     one heavy task, wall time only; prints no error figure
"""
import hashlib
import json
import math
import os
import random
import subprocess
import sys
import time
from multiprocessing import Pool

HERE = os.path.dirname(os.path.abspath(__file__))
PRED = os.path.join(HERE, "predictions-v2.md")
REPORT = os.path.join(HERE, "pairwise_sim_v2_report.json")

S_GRID = (0.05, 0.1, 0.2)
A1_POS = 0.8
PR_SD = 0.5          # present reader's per-read noise, in steps
PR_READS = 5
K_HEIGHT = 9
K_DEP = 4
REPEAT_SHARE = 0.1
LOCAL_DELTA = 0.05
R_MIN = 0.2
ORDER_REV = 0.6
ORDER_BETA = 1.0
LEN_RHO = 0.3
LEN_P = 0.01
CONE_PER_SCALE = 0.9
SQRT2 = math.sqrt(2.0)
LOG_SQRT_2PI = 0.5 * math.log(2.0 * math.pi)

G1 = [dict(grid="G1", N=N, s=s, arm="random", comp="good", gamma=0.0, m_list=(4, 8, 16), reps=100)
      for N in (31, 61) for s in S_GRID]
G2 = ([dict(grid="G2", N=60, s=s, arm=a, comp="good", gamma=0.0, m_list=(8, 16, 32), reps=50)
       for s in S_GRID for a in ("random", "adaptive")] +
      [dict(grid="G2", N=200, s=s, arm=a, comp="good", gamma=0.0, m_list=(8, 16, 32, 64, 128), reps=20)
       for s in S_GRID for a in ("random", "adaptive")])
G3 = ([dict(grid="G3", N=61, s=0.1, arm="random", comp="length", gamma=g, m_list=(8,), reps=200)
       for g in (0.0, 0.03, 0.1)] +
      [dict(grid="G3", N=61, s=0.1, arm="random", comp="first", gamma=0.0, m_list=(8,), reps=50)])
CONDITIONS = G1 + G2 + G3


# ---------------------------------------------------------------- probit helpers
def Phi(z):
    return 0.5 * math.erfc(-z / SQRT2)


def log_Phi(z):
    if z > -30.0:
        return math.log(0.5 * math.erfc(-z / SQRT2))
    return -0.5 * z * z - LOG_SQRT_2PI - math.log(-z) + math.log(1.0 - 1.0 / (z * z) + 3.0 / z ** 4)


def mills(z):
    if z > -30.0:
        return math.exp(-0.5 * z * z - LOG_SQRT_2PI) / (0.5 * math.erfc(-z / SQRT2))
    return -z / (1.0 - 1.0 / (z * z) + 3.0 / z ** 4)


# ---------------------------------------------------------------- fit (never uses s)
# theta = positions x[0..N-1] followed by beta at index N. A comparison is (w, l, sg): w beat l, and
# sg = +1 if w was shown first, -1 otherwise; P = Phi(x_w - x_l + sg * beta).
def objective(th, comps, mu, prec):
    n = len(th) - 1
    tot = 0.0
    for w, l, sg in comps:
        tot += log_Phi(th[w] - th[l] + sg * th[n])
    for i in range(n):
        tot -= 0.5 * prec * (th[i] - mu) ** 2
    tot -= 0.5 * th[n] ** 2
    return tot


def grad_w(th, comps, mu, prec):
    n = len(th) - 1
    g = [-prec * (th[i] - mu) for i in range(n)] + [-th[n]]
    wts = []
    for w, l, sg in comps:
        z = th[w] - th[l] + sg * th[n]
        r = mills(z)
        g[w] += r
        g[l] -= r
        g[n] += sg * r
        wts.append(r * (z + r))
    return g, wts


def hess_vec(v, comps, wts, prec):
    n = len(v) - 1
    out = [prec * v[i] for i in range(n)] + [v[n]]
    for (w, l, sg), c in zip(comps, wts):
        d = c * (v[w] - v[l] + sg * v[n])
        out[w] += d
        out[l] -= d
        out[n] += sg * d
    return out


def hess_diag(comps, wts, prec, n):
    dg = [prec] * n + [1.0]
    for (w, l, sg), c in zip(comps, wts):
        dg[w] += c
        dg[l] += c
        dg[n] += c
    return dg


def cg(b, comps, wts, prec, tol=1e-12, maxit=4000):
    n = len(b) - 1
    dg = hess_diag(comps, wts, prec, n)
    x = [0.0] * len(b)
    r = list(b)
    z = [a / d for a, d in zip(r, dg)]
    p = list(z)
    rz = sum(a * c for a, c in zip(r, z))
    b2 = sum(a * a for a in b)
    if b2 == 0.0:
        return x, False
    for _ in range(maxit):
        ap = hess_vec(p, comps, wts, prec)
        alpha = rz / sum(a * c for a, c in zip(p, ap))
        x = [a + alpha * c for a, c in zip(x, p)]
        r = [a - alpha * c for a, c in zip(r, ap)]
        if sum(a * a for a in r) <= tol * tol * b2:
            return x, False
        z = [a / d for a, d in zip(r, dg)]
        rz2 = sum(a * c for a, c in zip(r, z))
        p = [a + (rz2 / rz) * c for a, c in zip(z, p)]
        rz = rz2
    return x, True


def map_fit(th, comps, mu, prec, max_newton=100, step_tol=1e-9):
    th = list(th)
    f = objective(th, comps, mu, prec)
    capped = 0
    for it in range(1, max_newton + 1):
        g, wts = grad_w(th, comps, mu, prec)
        d, cap = cg(g, comps, wts, prec)
        capped += cap
        gd = sum(a * b for a, b in zip(g, d))
        t = 1.0
        while True:
            tn = [a + t * b for a, b in zip(th, d)]
            fn = objective(tn, comps, mu, prec)
            if fn >= f + 1e-4 * t * gd or t < 1e-10:
                break
            t *= 0.5
        th, f = tn, fn
        if max(abs(t * b) for b in d) < step_tol:
            return th, True, capped
    return th, False, capped


def eb_fit(th0, mu0, tau2_0, comps, max_outer=200, tol=1e-6, max_newton=100):
    """Empirical-Bayes MAP. Returns (theta, mu, tau2, converged, capped)."""
    th, mu, tau2 = list(th0), mu0, tau2_0
    n = len(th) - 1
    capped = 0
    for _ in range(max_outer):
        th, ok, cap = map_fit(th, comps, mu, 1.0 / tau2, max_newton=max_newton)
        capped += cap
        _, wts = grad_w(th, comps, mu, 1.0 / tau2)
        dg = hess_diag(comps, wts, 1.0 / tau2, n)
        mu_new = sum(th[:n]) / n
        tau2_new = (sum((a - mu_new) ** 2 for a in th[:n]) + sum(1.0 / d for d in dg[:n])) / n
        tau2_new = min(max(tau2_new, 1e-8), 1e8)
        done = abs(tau2_new - tau2) <= tol * tau2 and abs(mu_new - mu) <= tol * math.sqrt(tau2)
        mu, tau2 = mu_new, tau2_new
        if done and ok:
            th, ok, cap = map_fit(th, comps, mu, 1.0 / tau2, max_newton=max_newton)
            return th, mu, tau2, ok, capped + cap
    return th, mu, tau2, False, capped


# ---------------------------------------------------------------- design
def round_robin(n, rng):
    """Random round robin: list of rounds, each a list of pairs; odd n sits one item out per round."""
    items = list(range(n))
    rng.shuffle(items)
    if n % 2:
        items.append(None)
    k = len(items)
    rounds = []
    arr = list(items)
    for _ in range(k - 1):
        prs = []
        for i in range(k // 2):
            a, b = arr[i], arr[k - 1 - i]
            if a is not None and b is not None:
                prs.append((a, b))
        rounds.append(prs)
        arr = [arr[0]] + [arr[-1]] + arr[1:-1]
    rng.shuffle(rounds)
    return rounds


def swiss_no_repeat(est, met, rng):
    n = len(est)
    keys = sorted((est[i], rng.random(), i) for i in range(n))
    order = [k[2] for k in keys]
    paired = [False] * n
    pairs = []
    sitouts = 0
    for p in range(n):
        i = order[p]
        if paired[i]:
            continue
        ql, qr = p - 1, p + 1
        best = None
        while best is None:
            while ql >= 0 and paired[order[ql]]:
                ql -= 1
            while qr < n and paired[order[qr]]:
                qr += 1
            if ql < 0 and qr >= n:
                break
            if qr >= n or (ql >= 0 and abs(est[i] - est[order[ql]]) <= abs(est[order[qr]] - est[i])):
                j = order[ql]
                ql -= 1
            else:
                j = order[qr]
                qr += 1
            if j not in met[i]:
                best = j
        paired[i] = True
        if best is None:
            sitouts += 1
            continue
        paired[best] = True
        pairs.append((i, best))
    return pairs, sitouts


# ---------------------------------------------------------------- world
def world(cond, rep):
    n = cond["N"]
    rng = random.Random("pw50v2|truth|N%d|rep%d" % (n, rep))
    u = [0.0, A1_POS] + [rng.random() for _ in range(n - 2)]
    L = [rng.gauss(0.0, 1.0) for _ in range(n)]
    pr = random.Random("pw50v2|pr|N%d|rep%d" % (n, rep))

    def read_mean(x, K):
        return sum(min(K, max(0, round(K * x + pr.gauss(0.0, PR_SD)))) for _ in range(PR_READS)) / PR_READS / K
    T = [read_mean(x, K_HEIGHT) for x in u]
    TA1 = read_mean(u[1], K_DEP)
    return u, L, T, TA1


def one_run(cond, u, L, key):
    n = len(u)
    s, comp, gamma = cond["s"], cond["comp"], cond["gamma"]
    seen = [a + gamma * b for a, b in zip(u, L)]
    rp = random.Random("pw50v2|pair|" + key)
    rc = random.Random("pw50v2|cmp|" + key)
    rr = random.Random("pw50v2|rep|" + key)
    m_list = cond["m_list"]
    m_max = max(m_list)
    rr_schedule = round_robin(n, rp)
    met = [set() for _ in range(n)]
    comps = []
    swaps = []          # (original winner, repeat winner)
    th = [0.0] * (n + 1)
    mu, tau2 = 0.0, 1.0
    sitouts = 0
    out = {}

    def ask(a, b):      # a shown first
        p = 1.0 if comp == "first" else Phi((seen[a] - seen[b]) / s)
        return a if rc.random() < p else b

    for rnd in range(1, m_max + 1):
        if cond["arm"] == "random" or rnd == 1:
            pairs = rr_schedule[rnd - 1]
            sitouts += n - 2 * len(pairs)
        else:
            pairs, so = swiss_no_repeat(th[:n], met, rp)
            sitouts += so
        for i, j in pairs:
            assert j not in met[i]
            met[i].add(j)
            met[j].add(i)
            a, b = (i, j) if rp.random() < 0.5 else (j, i)
            w = ask(a, b)
            lo = b if w == a else a
            comps.append((w, lo, 1 if w == a else -1))
            if rr.random() < REPEAT_SHARE:
                w2 = ask(b, a)
                swaps.append((w, w2))
        if cond["arm"] == "adaptive" and rnd < m_max:
            th, ok, _ = map_fit(th, comps, mu, 1.0 / tau2, max_newton=3)
            mu = sum(th[:n]) / n
        if rnd in m_list:
            fth, fmu, ftau2, conv, capped = eb_fit(th, mu, tau2, comps)
            if cond["arm"] == "random":
                th, mu, tau2 = fth, fmu, ftau2
            rev = (sum(1 for a, b in swaps if a != b) / len(swaps)) if swaps else float("nan")
            out[rnd] = dict(x=fth[:n], beta=fth[n], tau2=ftau2, conv=conv, capped=capped,
                            strong=strongly_connected(n, comps), rev=rev, nswap=len(swaps),
                            sitouts=sitouts, ncomp=len(comps),
                            repeats=len(comps) - len({(min(w, l), max(w, l)) for w, l, _ in comps}))
    return out


def strongly_connected(n, comps):
    fwd = [[] for _ in range(n)]
    bwd = [[] for _ in range(n)]
    for w, l, _ in comps:
        fwd[w].append(l)
        bwd[l].append(w)

    def reach(adj):
        seen = {0}
        stack = [0]
        while stack:
            for j in adj[stack.pop()]:
                if j not in seen:
                    seen.add(j)
                    stack.append(j)
        return len(seen) == n
    return reach(fwd) and reach(bwd)


# ---------------------------------------------------------------- metrics
def mean(v):
    return sum(v) / len(v)


def var(v):
    mu = mean(v)
    return sum((a - mu) ** 2 for a in v) / (len(v) - 1)


def cov(a, b):
    ma, mb = mean(a), mean(b)
    return sum((x - ma) * (y - mb) for x, y in zip(a, b)) / (len(a) - 1)


def local_sq(err, u, idx):
    acc, cnt = 0.0, 0
    for ii in range(len(idx)):
        i = idx[ii]
        for jj in range(ii + 1, len(idx)):
            j = idx[jj]
            if abs(u[i] - u[j]) <= LOCAL_DELTA:
                acc += 0.5 * (err[i] - err[j]) ** 2
                cnt += 1
    return acc / cnt if cnt else float("nan")


def ranks(v):
    order = sorted(range(len(v)), key=lambda i: v[i])
    r = [0.0] * len(v)
    i = 0
    while i < len(order):
        j = i
        while j + 1 < len(order) and v[order[j + 1]] == v[order[i]]:
            j += 1
        for k in range(i, j + 1):
            r[order[k]] = (i + j) / 2.0 + 1
        i = j + 1
    return r


def betacf(a, b, x):
    qab, qap, qam = a + b, a + 1.0, a - 1.0
    c, d = 1.0, 1.0 - qab * x / qap
    d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
    h = d
    for m in range(1, 300):
        m2 = 2 * m
        aa = m * (b - m) * x / ((qam + m2) * (a + m2))
        d = 1.0 + aa * d
        d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
        c = 1.0 + aa / c if abs(1.0 + aa / c) > 1e-300 else 1e-300
        h *= d * c
        aa = -(a + m) * (qab + m) * x / ((a + m2) * (qap + m2))
        d = 1.0 + aa * d
        d = 1.0 / (d if abs(d) > 1e-300 else 1e-300)
        c = 1.0 + aa / c if abs(1.0 + aa / c) > 1e-300 else 1e-300
        de = d * c
        h *= de
        if abs(de - 1.0) < 3e-14:
            break
    return h


def betai(a, b, x):
    if x <= 0.0:
        return 0.0
    if x >= 1.0:
        return 1.0
    lbt = math.lgamma(a + b) - math.lgamma(a) - math.lgamma(b) + a * math.log(x) + b * math.log(1.0 - x)
    bt = math.exp(lbt)
    if x < (a + 1.0) / (a + b + 2.0):
        return bt * betacf(a, b, x) / a
    return 1.0 - bt * betacf(b, a, 1.0 - x) / b


def spearman_p(x, y):
    """Spearman rho and two-sided p by the t approximation."""
    rx, ry = ranks(x), ranks(y)
    rho = cov(rx, ry) / math.sqrt(var(rx) * var(ry))
    n = len(x)
    if abs(rho) >= 1.0:
        return rho, 0.0
    t = rho * math.sqrt((n - 2) / (1.0 - rho * rho))
    df = n - 2
    p = betai(0.5 * df, 0.5, df / (df + t * t))
    return rho, p


def pin_r(pA, pB, T):
    v = var([a - b for a, b in zip(pA, pB)]) / 2.0
    res = []
    for p in (pA, pB):
        vp = var(p)
        R = 1.0 - v / vp
        if R < R_MIN:
            res.append(None)
            continue
        b = cov(T, p) / vp / R
        a = mean(T) - b * mean(p)
        res.append(([a + b * x for x in p], b))
    return res


def pin_2(p, TA1):
    if p[1] <= p[0]:
        return None
    return [TA1 * (x - p[0]) / (p[1] - p[0]) for x in p]


def rms(v):
    return math.sqrt(sum(a * a for a in v) / len(v))


def task(args):
    ci, rep = args
    cond = CONDITIONS[ci]
    u, L, T, TA1 = world(cond, rep)
    n = len(u)
    s = cond["s"]
    base = "%s|N%d|s%g|%s|%s|g%g|rep%d" % (cond["grid"], n, s, cond["arm"], cond["comp"], cond["gamma"], rep)
    ra = one_run(cond, u, L, base + "|A")
    rb = one_run(cond, u, L, base + "|B")
    idx = list(range(2, n))
    uu = [u[i] for i in idx]
    res = {}
    for m in cond["m_list"]:
        A, B = ra[m], rb[m]
        xa = [s * v for v in A["x"]]
        xb = [s * v for v in B["x"]]
        e = [xa[i] - u[i] for i in range(n)]
        eo = [e[i] for i in idx]
        me = mean(eo)
        row = {}
        row["T"] = var(eo)
        xs = [A["x"][i] for i in idx]
        bb = cov(xs, uu) / var(xs)
        row["A"] = sum((t - (mean(uu) + bb * (x - mean(xs)))) ** 2 for x, t in zip(xs, uu)) / (len(idx) - 2)
        row["L"] = local_sq(e, u, idx)
        d = [xa[i] - xb[i] for i in idx]
        row["Sstar"] = var(d) / 2.0
        pr = pin_r(A["x"], B["x"], T)
        if pr[0] is None or pr[1] is None:
            row["noPinR"] = 1
        else:
            row["noPinR"] = 0
            pa, ba = pr[0]
            pb, _ = pr[1]
            er = [pa[i] - u[i] for i in range(n)]
            row["R"] = sum(er[i] ** 2 for i in idx) / len(idx)
            row["RS"] = sum((pa[i] - pb[i]) ** 2 for i in idx) / len(idx) / 2.0
            row["RL"] = local_sq(er, u, idx)
            row["b_over_s"] = ba / s
            rho, p = spearman_p([L[i] for i in idx], [pa[i] - T[i] for i in idx])
            row["len_rho"] = rho
            row["len_stop"] = int(abs(rho) >= LEN_RHO and p <= LEN_P)
        p2a, p2b = pin_2(A["x"], TA1), pin_2(B["x"], TA1)
        if p2a is None or p2b is None:
            row["noPin2"] = 1
        else:
            row["noPin2"] = 0
            e2 = [p2a[i] - u[i] for i in range(n)]
            row["P2"] = sum(e2[i] ** 2 for i in idx) / len(idx)
            row["P2S"] = sum((p2a[i] - p2b[i]) ** 2 for i in idx) / len(idx) / 2.0
        row["strong"] = int(A["strong"])
        row["tau_scale"] = math.sqrt(A["tau2"]) * s
        row["rev"] = A["rev"]
        row["beta"] = A["beta"]
        row["order_stop"] = int((A["rev"] == A["rev"] and A["rev"] >= ORDER_REV) or abs(A["beta"]) >= ORDER_BETA)
        row["conv"] = int(A["conv"] and B["conv"])
        row["capped"] = A["capped"] + B["capped"]
        row["repeats"] = A["repeats"] + B["repeats"]
        row["sitouts_per_round"] = A["sitouts"] / m
        res[m] = row
    return ci, rep, res


# ---------------------------------------------------------------- report
def sha256_file(p):
    with open(p, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def git(*a):
    try:
        return subprocess.run(["git", "-C", HERE] + list(a), capture_output=True, text=True,
                              timeout=20).stdout.strip() or "unavailable"
    except Exception:
        return "unavailable"


def header():
    print("pairwise_sim_v2.py (tracker #50, #58)")
    print("predictions-v2.md sha256:", sha256_file(PRED) if os.path.exists(PRED) else "MISSING")
    print("pairwise_sim_v2.py sha256:", sha256_file(os.path.abspath(__file__)))
    print("HEAD:", git("rev-parse", "HEAD"))
    print("last commit touching predictions-v2.md:", git("log", "-1", "--format=%H %cI", "--", "predictions-v2.md"))
    print("working tree status of run folder:", git("status", "--short", "--", ".") or "clean")
    print("python:", sys.version.split()[0])
    sys.stdout.flush()


def summarise(results):
    by = {}
    for ci, rep, res in results:
        by.setdefault(ci, []).append((rep, res))
    out = []
    for ci, lst in sorted(by.items()):
        lst.sort(key=lambda t: t[0])
        cond = CONDITIONS[ci]
        for m in cond["m_list"]:
            rows = [r[m] for _, r in lst]
            agg = {"grid": cond["grid"], "N": cond["N"], "s": cond["s"], "arm": cond["arm"],
                   "comp": cond["comp"], "gamma": cond["gamma"], "m": m, "reps": len(rows)}
            for k in ("T", "A", "L", "Sstar"):
                vals = [r[k] for r in rows if r[k] == r[k]]
                agg["E_" + k] = math.sqrt(mean(vals)) if vals else float("nan")
            for k in ("R", "RS", "RL", "P2", "P2S"):
                vals = [r[k] for r in rows if k in r and r[k] == r[k]]
                agg["E_" + k] = math.sqrt(mean(vals)) if vals else float("nan")
            for k in ("b_over_s", "tau_scale", "beta", "len_rho"):
                vals = [r[k] for r in rows if k in r]
                agg[k] = mean(vals) if vals else float("nan")
            revs = [r["rev"] for r in rows if r["rev"] == r["rev"]]
            agg["rev_mean"] = mean(revs) if revs else float("nan")
            agg["rev_max"] = max(revs) if revs else float("nan")
            agg["beta_absmax"] = max(abs(r["beta"]) for r in rows)
            for k in ("noPinR", "noPin2", "strong", "order_stop", "len_stop", "conv"):
                agg[k] = sum(r.get(k, 0) for r in rows)
            agg["capped"] = sum(r["capped"] for r in rows)
            agg["repeats"] = sum(r["repeats"] for r in rows)
            agg["sitouts_per_round"] = mean([r["sitouts_per_round"] for r in rows])
            out.append(agg)
    return out


def print_report(summ, wall):
    f = CONE_PER_SCALE
    print("\nDeclared conversion: cone = %.1f x scale (height; declared, not adopted)." % f)
    print("Oracle: E_T* (s known, mean removed), E_A (best affine), E_L (local), E_S* (unpinned replicate).")
    print("Real:   E_R / E_RS / E_RL (regression pin: total, replicate, local); E_2 / E_2S (two-anchor pin).")
    hdr = ("grid N   s     arm      comp   g     m   E_T*   E_A    E_L    E_S*   E_R    E_RS   E_RL   E_2    "
           "E_2S   RS/R  RS/S* 2/R   b/s   strong tau*s rev   rev_mx |b|mx ordSt lenSt noPinR/2 conv cap rep sit/rd")
    print(hdr)
    for a in summ:
        def g(k):
            return a[k]
        rr = g("E_RS") / g("E_R") if g("E_R") == g("E_R") and g("E_R") > 0 else float("nan")
        rs = g("E_RS") / g("E_Sstar") if g("E_Sstar") > 0 else float("nan")
        r2 = g("E_P2") / g("E_R") if g("E_R") == g("E_R") and g("E_R") > 0 else float("nan")
        print("%-4s %-4d %-5g %-8s %-6s %-5g %-3d %.4f %.4f %.4f %.4f %.4f %.4f %.4f %.4f %.4f %5.2f %5.2f %5.2f "
              "%5.2f %3d/%-3d %.3f %.3f %.3f %.2f  %3d   %3d   %d/%d    %d/%d %d %d %.2f" % (
                  g("grid"), g("N"), g("s"), g("arm"), g("comp"), g("gamma"), g("m"), g("E_T"), g("E_A"),
                  g("E_L"), g("E_Sstar"), g("E_R"), g("E_RS"), g("E_RL"), g("E_P2"), g("E_P2S"), rr, rs, r2,
                  g("b_over_s"), g("strong"), g("reps"), g("tau_scale"), g("rev_mean"), g("rev_max"),
                  g("beta_absmax"), g("order_stop"), g("len_stop"), g("noPinR"), g("noPin2"), g("conv"),
                  g("reps"), g("capped"), g("repeats"), g("sitouts_per_round")))
    print("\nwall time: %.1f s" % wall)


# ---------------------------------------------------------------- self-test
def selftest():
    ok = True

    def check(name, cond):
        nonlocal ok
        print(("PASS " if cond else "FAIL ") + name)
        ok = ok and cond

    rng = random.Random("pw50v2|selftest")
    n = 12
    th = [rng.gauss(0, 1) for _ in range(n)] + [0.3]
    comps = []
    for _ in range(70):
        a, b = rng.randrange(n), rng.randrange(n)
        if a != b:
            comps.append((a, b, rng.choice((1, -1))))
    mu, prec = 0.2, 0.7
    g, wts = grad_w(th, comps, mu, prec)
    h = 1e-6
    err = 0.0
    for i in range(n + 1):
        tp = list(th); tp[i] += h
        tm = list(th); tm[i] -= h
        fd = (objective(tp, comps, mu, prec) - objective(tm, comps, mu, prec)) / (2 * h)
        err = max(err, abs(fd - g[i]) / max(1.0, abs(g[i])))
    check("gradient incl. order effect matches finite differences (%.1e)" % err, err < 1e-5)
    v = [rng.gauss(0, 1) for _ in range(n + 1)]
    hv = hess_vec(v, comps, wts, prec)
    gp, _ = grad_w([a + h * b for a, b in zip(th, v)], comps, mu, prec)
    gm, _ = grad_w([a - h * b for a, b in zip(th, v)], comps, mu, prec)
    herr = max(abs(x + (p - q) / (2 * h)) / max(1.0, abs(x)) for x, p, q in zip(hv, gp, gm))
    check("Hessian-vector product matches finite differences (%.1e)" % herr, herr < 1e-4)
    # empirical-Bayes convergence on comparisons generated by the good comparator (outcomes with
    # signal; on pure-noise outcomes tau correctly shrinks toward 0 and the loop converges slowly)
    us = [rng.random() for _ in range(n)]
    sig = []
    for r in round_robin(n, rng)[:8]:
        for i, j in r:
            w = i if rng.random() < Phi((us[i] - us[j]) / 0.1) else j
            sig.append((w, j if w == i else i, rng.choice((1, -1))))
    fth, fmu, ftau2, conv, cap = eb_fit([0.0] * (n + 1), 0.0, 1.0, sig)
    gf, _ = grad_w(fth, sig, fmu, 1.0 / ftau2)
    check("empirical-Bayes fit converges with zero gradient (max |g| %.1e)" % max(map(abs, gf)),
          conv and cap == 0 and max(map(abs, gf)) < 1e-6)
    # invariance: the fit never sees s, so scaling truth and s together gives identical comparisons
    cond_a = dict(grid="T", N=21, s=0.1, arm="random", comp="good", gamma=0.0, m_list=(4,), reps=1)
    cond_b = dict(cond_a, s=0.2)
    u = [x for x in world(cond_a, 0)[0]]
    L = [0.0] * 21
    ra = one_run(cond_a, u, L, "inv")
    rb = one_run(cond_b, [2 * x for x in u], L, "inv")
    check("fit invariant to s (truth x2, s x2 -> identical fitted positions)",
          max(abs(a - b) for a, b in zip(ra[4]["x"], rb[4]["x"])) == 0.0)
    # round robin: no repeats, perfect matchings, odd pools sit one out per round
    for N in (30, 31, 61, 200):
        rounds = round_robin(N, random.Random("rr%d" % N))
        seen_pairs = set()
        good = True
        for prs in rounds:
            flat = [i for p in prs for i in p]
            good = good and len(flat) == len(set(flat)) and len(flat) == N - (N % 2)
            for a, b in prs:
                key = (min(a, b), max(a, b))
                good = good and key not in seen_pairs
                seen_pairs.add(key)
        check("round robin N=%d: %d rounds, no repeats, one sit-out per round if odd" % (N, len(rounds)),
              good and len(rounds) == (N - 1 if N % 2 == 0 else N) and len(seen_pairs) == N * (N - 1) // 2)
    # Swiss without repeats never repeats and counts sit-outs
    nn = 31
    est = [random.Random(5).random() for _ in range(nn)]
    met = [set() for _ in range(nn)]
    rep_free = True
    tot_sit = 0
    for _ in range(30):
        prs, so = swiss_no_repeat(est, met, random.Random(7))
        tot_sit += so
        for a, b in prs:
            rep_free = rep_free and b not in met[a]
            met[a].add(b); met[b].add(a)
    check("Swiss without repeats: no repeat in 30 rounds at N = 31 (sit-outs %d > 0 expected)" % tot_sit,
          rep_free and tot_sit > 0)
    # always-first comparator: reversal rate exactly 1
    cond_f = dict(grid="T", N=31, s=0.1, arm="random", comp="first", gamma=0.0, m_list=(8,), reps=1)
    uf, Lf, _, _ = world(cond_f, 0)
    rf = one_run(cond_f, uf, Lf, "first")
    check("always-first comparator: reversal rate 1 (%d repeats)" % rf[8]["nswap"], rf[8]["rev"] == 1.0)
    # Spearman p sanity: perfect monotone gives rho 1; t-approximation p for rho 0.3, n 59
    rho, p = spearman_p(list(range(10)), [x * x for x in range(10)])
    _, p3 = spearman_p([0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [1, 0, 3, 2, 5, 4, 7, 6, 9, 8])
    check("Spearman: monotone rho = 1; near-monotone p small (%.2g)" % p3, abs(rho - 1) < 1e-12 and p3 < 0.001)
    check("incomplete beta: I_0.5(2,2) = 0.5", abs(betai(2, 2, 0.5) - 0.5) < 1e-12)
    # determinism and prefixes
    cd = dict(grid="T", N=31, s=0.1, arm="adaptive", comp="good", gamma=0.0, m_list=(4, 8), reps=1)
    ud, Ld, _, _ = world(cd, 0)
    a1 = one_run(cd, ud, Ld, "det")
    a2 = one_run(cd, ud, Ld, "det")
    check("deterministic adaptive run", a1[8]["x"] == a2[8]["x"])
    a3 = one_run(dict(cd, m_list=(4,)), ud, Ld, "det")
    check("prefix: a run stopped at m = 4 has the same comparisons count as the longer run's m = 4 snapshot",
          a3[4]["ncomp"] == a1[4]["ncomp"])
    print("SELFTEST", "OK" if ok else "FAILED")
    return ok


def main():
    if "--selftest" in sys.argv:
        sys.exit(0 if selftest() else 1)
    header()
    if "--timing" in sys.argv:
        ci = [i for i, c in enumerate(CONDITIONS) if c["N"] == 200 and c["arm"] == "adaptive" and c["s"] == 0.05][0]
        t0 = time.time()
        task((ci, 0))
        print("timing: one task (N = 200, s = 0.05, adaptive, replicate 0, two runs to m = 128): %.1f s; "
              "no metric printed" % (time.time() - t0))
        return
    tasks = [(ci, rep) for ci, c in enumerate(CONDITIONS) for rep in range(c["reps"])]
    tasks.sort(key=lambda t: -CONDITIONS[t[0]]["N"] * max(CONDITIONS[t[0]]["m_list"]))
    workers = max(1, min(8, (os.cpu_count() or 2) - 1))
    print("tasks: %d; workers: %d" % (len(tasks), workers))
    sys.stdout.flush()
    t0 = time.time()
    with Pool(workers) as pool:
        results = pool.map(task, tasks, chunksize=1)
    wall = time.time() - t0
    summ = summarise(results)
    print_report(summ, wall)
    with open(REPORT, "w") as fh:
        json.dump({"tracker": "#50, #58", "predictions_sha256": sha256_file(PRED),
                   "script_sha256": sha256_file(os.path.abspath(__file__)), "wall_s": wall,
                   "summary": summ}, fh, indent=1, sort_keys=True)
    print("wrote", REPORT)


if __name__ == "__main__":
    main()
