# SPDX-License-Identifier: MIT
"""Pairwise reader simulation (tracker #50). Standard library only; deterministic seeds.

Declared synthetic system (DESIGN.md §5; a simulation mapping, never a theory default):
  - N passages with true positions x_i drawn i.i.d. uniform on the unit scale [0, 1].
  - Comparator (Thurstone case V): asked "which of i, j is higher", it answers i with probability
    Phi((x_i - x_j) / s). Every comparison is independent. No ties, no position bias, s constant
    along the scale. s in {0.05, 0.1, 0.2} scale units.
  - Bias arm only: the comparator sees x_i + b_i, with b_i ~ N(0, 0.01^2) fixed per passage per reader.
  - m comparisons per passage, m in {2, 4, 8, 16, 32} (the brief's grid; for N = 200 also 64 and 128,
    an exploratory extension, labelled as such), made in m rounds; each round is a perfect
    matching of the N passages (each passage compared exactly once per round), so a run of m rounds
    costs N*m/2 comparisons. Results for smaller m are the prefixes (first m rounds) of the longest run.
      random   : each round a uniformly random perfect matching.
      adaptive : round 1 random; later rounds Swiss pairing on the running estimate: walk the passages
                 in order of their current estimate; pair each unpaired passage with the unpaired
                 passage nearest to it in estimate that it has not met yet (ties: lower position in
                 the order); a repeat pair only if no new partner is left (counted).
                 Running estimate: warm-started MAP fit, at most 3 Newton steps per round.
  - Recovery: maximum a posteriori probit fit with the comparator scale s known, each position with a
    weak prior N(0.5, 0.5^2) (keeps passages that win or lose every comparison finite). Newton with
    a conjugate-gradient solve (Jacobi preconditioner) and backtracking line search, to convergence
    (max |step| < 1e-8) at every reported m.
Metrics per run (e = recovered - true):
  E_T  sd of e after removing its mean (translation)                    [primary]
  E_I  as E_T, passages with true position in [0.1, 0.9] only
  E_A  residual sd of the least-squares map true ~ a + b * recovered     [best affine calibration]
  E_L  RMS of (e_i - e_j)/sqrt(2) over pairs with |x_i - x_j| <= 0.05     [local error]
  E_S  sd of (run A - run B, mean removed)/sqrt(2); two independent runs, same reader, no truth used
  E_2  as E_S between reader 1's run A and reader 2's run (bias arm only)
Pooled over replicates as the root of the mean per-replicate variance.
Conversion to cone units (declared, not adopted; DESIGN.md §6): cone = 0.9 * scale (height).

Usage:
  python3 pairwise_sim.py              full run; prints the report; writes pairwise_sim_report.json
  python3 pairwise_sim.py --selftest   checks only; prints no error figure
  python3 pairwise_sim.py --timing     one task, wall time only; prints no error figure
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
PRED = os.path.join(HERE, "predictions.md")
REPORT = os.path.join(HERE, "pairwise_sim_report.json")

S_GRID = (0.05, 0.1, 0.2)
M_GRID = (2, 4, 8, 16, 32)          # the brief's grid
M_EXT = (64, 128)                    # exploratory extension beyond the brief's grid, N = 200 only
M_LIST = {60: M_GRID, 200: M_GRID + M_EXT}
N_GRID = (60, 200)
REPS = {60: 100, 200: 20}
ARMS = ("random", "adaptive")
BIAS_SD = 0.01
BIAS_N = 60
BIAS_S = (0.05, 0.1)
BIAS_REPS = 100
PRIOR_MEAN = 0.5
PRIOR_PREC = 1.0 / 0.25  # prior sd 0.5
LOCAL_DELTA = 0.05
CONE_PER_SCALE = 0.9
BAR_CONE = 0.01
ROUND_NEWTON = 3
SQRT2 = math.sqrt(2.0)
LOG_SQRT_2PI = 0.5 * math.log(2.0 * math.pi)


# ---------------------------------------------------------------- probit helpers
def log_Phi(z):
    if z > -30.0:
        return math.log(0.5 * math.erfc(-z / SQRT2))
    # asymptotic: log phi(z) - log(-z) + log(1 - 1/z^2 + 3/z^4)
    return -0.5 * z * z - LOG_SQRT_2PI - math.log(-z) + math.log(1.0 - 1.0 / (z * z) + 3.0 / z ** 4)


def mills(z):
    """r(z) = phi(z) / Phi(z)."""
    if z > -30.0:
        return math.exp(-0.5 * z * z - LOG_SQRT_2PI) / (0.5 * math.erfc(-z / SQRT2))
    return -z / (1.0 - 1.0 / (z * z) + 3.0 / z ** 4)


def Phi(z):
    return 0.5 * math.erfc(-z / SQRT2)


# ---------------------------------------------------------------- fit
def objective(x, comps, s):
    tot = 0.0
    for w, l in comps:
        tot += log_Phi((x[w] - x[l]) / s)
    for xi in x:
        tot -= 0.5 * PRIOR_PREC * (xi - PRIOR_MEAN) ** 2
    return tot


def grad_and_weights(x, comps, s):
    n = len(x)
    g = [-PRIOR_PREC * (xi - PRIOR_MEAN) for xi in x]
    wts = []
    for w, l in comps:
        z = (x[w] - x[l]) / s
        r = mills(z)
        g[w] += r / s
        g[l] -= r / s
        wts.append(r * (z + r) / (s * s))
    return g, wts


def hess_vec(v, comps, wts):
    out = [PRIOR_PREC * vi for vi in v]
    for (w, l), c in zip(comps, wts):
        d = c * (v[w] - v[l])
        out[w] += d
        out[l] -= d
    return out


def cg_solve(b, comps, wts, n, tol=1e-12, maxit=4000):
    diag = [PRIOR_PREC] * n
    for (w, l), c in zip(comps, wts):
        diag[w] += c
        diag[l] += c
    x = [0.0] * n
    r = list(b)
    z = [ri / di for ri, di in zip(r, diag)]
    p = list(z)
    rz = sum(ri * zi for ri, zi in zip(r, z))
    b2 = sum(bi * bi for bi in b)
    if b2 == 0.0:
        return x, 0, False
    for it in range(1, maxit + 1):
        ap = hess_vec(p, comps, wts)
        alpha = rz / sum(pi * api for pi, api in zip(p, ap))
        x = [xi + alpha * pi for xi, pi in zip(x, p)]
        r = [ri - alpha * api for ri, api in zip(r, ap)]
        rr = sum(ri * ri for ri in r)
        if rr <= tol * tol * b2:
            return x, it, False
        z = [ri / di for ri, di in zip(r, diag)]
        rz_new = sum(ri * zi for ri, zi in zip(r, z))
        beta = rz_new / rz
        rz = rz_new
        p = [zi + beta * pi for zi, pi in zip(z, p)]
    return x, maxit, True


def fit(x0, comps, s, max_newton=200, step_tol=1e-8):
    """MAP probit fit. Returns (x, newton_iters, converged, cg_capped_count)."""
    x = list(x0)
    n = len(x)
    f = objective(x, comps, s)
    capped = 0
    for it in range(1, max_newton + 1):
        g, wts = grad_and_weights(x, comps, s)
        d, _, cap = cg_solve(g, comps, wts, n)
        capped += cap
        gd = sum(gi * di for gi, di in zip(g, d))
        t = 1.0
        while True:
            xn = [xi + t * di for xi, di in zip(x, d)]
            fn = objective(xn, comps, s)
            if fn >= f + 1e-4 * t * gd or t < 1e-10:
                break
            t *= 0.5
        x, f = xn, fn
        if max(abs(t * di) for di in d) < step_tol:
            return x, it, True, capped
    return x, max_newton, False, capped


# ---------------------------------------------------------------- pairing
def random_matching(n, rng):
    idx = list(range(n))
    rng.shuffle(idx)
    return [(idx[2 * k], idx[2 * k + 1]) for k in range(n // 2)]


def swiss_matching(est, met, rng):
    """Walk passages in order of estimate (ties broken by a seeded random key). Each unpaired passage
    takes the nearest unpaired passage in estimate that it has not met (scan outward in the order,
    nearer |estimate difference| first, the lower position on a tie); a repeat only if none is left."""
    n = len(est)
    keys = [(est[i], rng.random(), i) for i in range(n)]
    order = [k[2] for k in sorted(keys)]
    paired = [False] * n
    pairs = []
    repeats = 0
    for p in range(n):
        i = order[p]
        if paired[i]:
            continue
        ql, qr = p - 1, p + 1
        best = None
        best_any = None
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
            if best_any is None:
                best_any = j
            if j not in met[i]:
                best = j
        if best is None:
            best = best_any
            repeats += 1
        paired[i] = paired[best] = True
        pairs.append((i, best))
    return pairs, repeats


# ---------------------------------------------------------------- one run
def compare(i, j, seen, s, rng):
    """Return (winner, loser) under the comparator."""
    p = Phi((seen[i] - seen[j]) / s)
    return (i, j) if rng.random() < p else (j, i)


def one_run(truth, bias, s, arm, key, m_list=M_GRID):
    """Run max(m_list) rounds; return {m: (estimate, diag)} for m in m_list."""
    m_max = max(m_list)
    n = len(truth)
    seen = [t + b for t, b in zip(truth, bias)]
    rng_pair = random.Random("pw50|pair|" + key)
    rng_cmp = random.Random("pw50|cmp|" + key)
    comps = []
    met = [set() for _ in range(n)]
    est = [PRIOR_MEAN] * n
    out = {}
    repeats = 0
    for rnd in range(1, m_max + 1):
        if arm == "random" or rnd == 1:
            pairs = random_matching(n, rng_pair)
            for i, j in pairs:
                if j in met[i]:
                    repeats += 1
        else:
            pairs, rep = swiss_matching(est, met, rng_pair)
            repeats += rep
        for i, j in pairs:
            met[i].add(j)
            met[j].add(i)
            comps.append(compare(i, j, seen, s, rng_cmp))
        if arm == "adaptive" and rnd < m_max:
            # running estimate used only for the next round's pairing: at most ROUND_NEWTON Newton steps,
            # warm-started; it never depends on which m are reported
            est, _, _, _ = fit(est, comps, s, max_newton=ROUND_NEWTON)
        if rnd in m_list:
            # reported estimate: converged MAP fit (unique optimum: the log-posterior is strictly concave)
            start = out[max(k for k in out)][0] if out else [PRIOR_MEAN] * n
            xf, it, conv, capped = fit(start, comps, s)
            dabs = [abs(truth[w] - truth[l]) for w, l in comps]
            diag = {
                "newton_iters": it, "converged": conv, "cg_capped": capped, "repeat_pairs": repeats,
                "informative_share": sum(1 for d in dabs if d < 2 * s) / len(dabs),
                "mean_abs_delta_over_s": sum(dabs) / len(dabs) / s,
                "comparisons": len(comps),
            }
            out[rnd] = (xf, diag)
    return out


# ---------------------------------------------------------------- metrics
def _var(v):
    mu = sum(v) / len(v)
    return sum((a - mu) ** 2 for a in v) / (len(v) - 1)


def metrics_truth(truth, est):
    e = [a - b for a, b in zip(est, truth)]
    mu = sum(e) / len(e)
    vt = sum((a - mu) ** 2 for a in e) / (len(e) - 1)
    inner = [a - mu for a, t in zip(e, truth) if 0.1 <= t <= 0.9]
    vi = sum(a * a for a in inner) / max(1, len(inner) - 1)
    # affine: truth ~ a + b * est
    n = len(est)
    mx = sum(est) / n
    my = sum(truth) / n
    sxx = sum((a - mx) ** 2 for a in est)
    sxy = sum((a - mx) * (b - my) for a, b in zip(est, truth))
    b = sxy / sxx if sxx > 0 else 0.0
    res = [t - (my + b * (a - mx)) for a, t in zip(est, truth)]
    va = sum(r * r for r in res) / (n - 2)
    # local
    acc = 0.0
    cnt = 0
    for i in range(n):
        for j in range(i + 1, n):
            if abs(truth[i] - truth[j]) <= LOCAL_DELTA:
                acc += 0.5 * (e[i] - e[j]) ** 2
                cnt += 1
    vl = acc / cnt if cnt else float("nan")
    return {"T": vt, "I": vi, "A": va, "L": vl}


def metric_between(a, b):
    d = [x - y for x, y in zip(a, b)]
    return _var(d) / 2.0


# ---------------------------------------------------------------- tasks
def truth_for(n, rep):
    rng = random.Random("pw50|truth|N%d|rep%d" % (n, rep))
    return [rng.random() for _ in range(n)]


def bias_for(n, rep, reader):
    rng = random.Random("pw50|bias|N%d|rep%d|%s" % (n, rep, reader))
    return [rng.gauss(0.0, BIAS_SD) for _ in range(n)]


def task_main(args):
    n, s, arm, rep = args
    truth = truth_for(n, rep)
    zero = [0.0] * n
    base = "N%d|s%g|%s|rep%d" % (n, s, arm, rep)
    ra = one_run(truth, zero, s, arm, base + "|runA", M_LIST[n])
    rb = one_run(truth, zero, s, arm, base + "|runB", M_LIST[n])
    res = {}
    for m in M_LIST[n]:
        xa, da = ra[m]
        xb, db = rb[m]
        mt = metrics_truth(truth, xa)
        mt["S"] = metric_between(xa, xb)
        mt["diag"] = [da, db]
        res[m] = mt
    return ("main", n, s, arm, rep, res)


def task_bias(args):
    n, s, arm, rep = args
    truth = truth_for(n, rep)
    b1 = bias_for(n, rep, "R1")
    b2 = bias_for(n, rep, "R2")
    base = "bias|N%d|s%g|%s|rep%d" % (n, s, arm, rep)
    ra = one_run(truth, b1, s, arm, base + "|R1A")
    ra2 = one_run(truth, b1, s, arm, base + "|R1B")
    rr = one_run(truth, b2, s, arm, base + "|R2")
    res = {}
    for m in M_GRID:
        xa, da = ra[m]
        mt = metrics_truth(truth, xa)
        mt["S"] = metric_between(xa, ra2[m][0])
        mt["2"] = metric_between(xa, rr[m][0])
        mt["diag"] = [da, ra2[m][1], rr[m][1]]
        res[m] = mt
    return ("bias", n, s, arm, rep, res)


def run_task(t):
    kind, args = t
    return task_main(args) if kind == "main" else task_bias(args)


def all_tasks():
    tasks = []
    for n in N_GRID:
        for s in S_GRID:
            for arm in ARMS:
                for rep in range(REPS[n]):
                    tasks.append(("main", (n, s, arm, rep)))
    for s in BIAS_S:
        for arm in ARMS:
            for rep in range(BIAS_REPS):
                tasks.append(("bias", (BIAS_N, s, arm, rep)))
    # longest first (N = 200 adaptive) for load balance; order does not affect any result
    tasks.sort(key=lambda t: (-t[1][0], t[1][2] != "adaptive"))
    return tasks


# ---------------------------------------------------------------- report
def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        h.update(f.read())
    return h.hexdigest()


def git(*a):
    try:
        return subprocess.run(["git", "-C", HERE] + list(a), capture_output=True, text=True,
                              timeout=20).stdout.strip() or "unavailable"
    except Exception:
        return "unavailable"


def header():
    print("pairwise_sim.py (tracker #50)")
    print("predictions.md sha256:", sha256_file(PRED) if os.path.exists(PRED) else "MISSING")
    print("pairwise_sim.py sha256:", sha256_file(os.path.abspath(__file__)))
    print("HEAD:", git("rev-parse", "HEAD"))
    print("last commit touching predictions.md:", git("log", "-1", "--format=%H %cI", "--", "predictions.md"))
    print("working tree status of run folder:", git("status", "--short", "--", ".") or "clean")
    print("python:", sys.version.split()[0])
    sys.stdout.flush()


def pooled(vals):
    return math.sqrt(sum(vals) / len(vals))


def across_rep_sd(vals):
    sds = [math.sqrt(v) for v in vals]
    return math.sqrt(_var(sds)) if len(sds) > 1 else 0.0


def summarise(results):
    summ = {"main": {}, "bias": {}}
    groups = {}
    for kind, n, s, arm, rep, res in results:
        groups.setdefault((kind, n, s, arm), []).append((rep, res))
    for (kind, n, s, arm), lst in sorted(groups.items()):
        lst.sort(key=lambda t: t[0])
        for m in (M_LIST[n] if kind == "main" else M_GRID):
            keys = ["T", "I", "A", "L", "S"] + (["2"] if kind == "bias" else [])
            row = {}
            for k in keys:
                vals = [res[m][k] for _, res in lst]
                row["E_" + k] = pooled(vals)
                if k == "T":
                    row["E_T_rep_sd"] = across_rep_sd(vals)
            diags = [d for _, res in lst for d in res[m]["diag"]]
            row["reps"] = len(lst)
            row["nonconverged"] = sum(1 for d in diags if not d["converged"])
            row["cg_capped"] = sum(d["cg_capped"] for d in diags)
            row["repeat_pairs_mean"] = sum(d["repeat_pairs"] for d in diags) / len(diags)
            row["repeat_pairs_max"] = max(d["repeat_pairs"] for d in diags)
            row["informative_share"] = sum(d["informative_share"] for d in diags) / len(diags)
            row["calls_per_run_per_axis"] = n * m // 2
            summ[kind]["N%d|s%g|%s|m%d" % (n, s, arm, m)] = row
    return summ


def print_report(summ, wall):
    f = CONE_PER_SCALE
    bar_scale = BAR_CONE / f
    print("\nDeclared conversion: cone = %.1f x scale (height; declared, not adopted). "
          "A hundredth of the cone = %.4f scale units." % (f, bar_scale))
    for n in N_GRID:
        for arm in ARMS:
            print("\n== main grid, N = %d, %s pairing, %d replicates x 2 runs ==" % (n, arm, REPS[n]))
            print("  s     m  calls/axis   E_T    (cone)  rep-sd   E_I    E_A    E_L    E_S   "
                  "E_S/E_T E_T/E_L inf.share rep.pairs nonconv cgcap")
            for s in S_GRID:
                for m in M_LIST[n]:
                    if m in M_EXT:
                        print("  (m = %d: exploratory extension beyond the brief's grid)" % m)
                    r = summ["main"]["N%d|s%g|%s|m%d" % (n, s, arm, m)]
                    flag = " <=bar" if r["E_T"] <= bar_scale else ""
                    flagl = " L<=bar" if r["E_L"] <= bar_scale else ""
                    print("  %-5g %2d  %6d     %.4f (%.4f) %.4f  %.4f %.4f %.4f %.4f  %5.2f   %5.2f    "
                          "%.3f    %5.2f/%-3d %3d %4d%s%s" % (
                              s, m, r["calls_per_run_per_axis"], r["E_T"], f * r["E_T"], r["E_T_rep_sd"],
                              r["E_I"], r["E_A"], r["E_L"], r["E_S"], r["E_S"] / r["E_T"],
                              r["E_T"] / r["E_L"], r["informative_share"], r["repeat_pairs_mean"],
                              r["repeat_pairs_max"], r["nonconverged"], r["cg_capped"], flag, flagl))
    print("\n== bias adversary: each reader's per-passage bias sd %.2f, N = %d, %d replicates ==" % (
        BIAS_SD, BIAS_N, BIAS_REPS))
    print("  s     arm       m   E_T    E_S    E_2    E_S/E_T E_2/E_T  E_T(no bias, main grid)")
    for s in BIAS_S:
        for arm in ARMS:
            for m in M_GRID:
                r = summ["bias"]["N%d|s%g|%s|m%d" % (BIAS_N, s, arm, m)]
                r0 = summ["main"]["N%d|s%g|%s|m%d" % (BIAS_N, s, arm, m)]
                print("  %-5g %-8s %2d  %.4f %.4f %.4f  %5.2f   %5.2f    %.4f" % (
                    s, arm, m, r["E_T"], r["E_S"], r["E_2"], r["E_S"] / r["E_T"], r["E_2"] / r["E_T"],
                    r0["E_T"]))
    print("\n== calls (arithmetic): N*m/2 per run per axis ==")
    for n in N_GRID:
        print("  N = %d: " % n + ", ".join("m=%d: %d" % (m, n * m // 2) for m in M_LIST[n]))
    print("\nwall time: %.1f s" % wall)


# ---------------------------------------------------------------- self-test
def selftest():
    ok = True

    def check(name, cond):
        nonlocal ok
        print(("PASS " if cond else "FAIL ") + name)
        ok = ok and cond

    # probit helpers against direct formulas and continuity at the switch
    for z in (-5.0, -1.0, 0.0, 1.5, 4.0):
        direct = math.exp(-0.5 * z * z) / math.sqrt(2 * math.pi) / Phi(z)
        check("mills(%g) matches direct" % z, abs(mills(z) - direct) < 1e-12 * max(1, direct))
        check("log_Phi(%g) matches direct" % z, abs(log_Phi(z) - math.log(Phi(z))) < 1e-12)
    check("mills continuous at -30", abs(mills(-30.0000001) - mills(-29.9999999)) / mills(-30) < 1e-6)
    check("log_Phi continuous at -30", abs(log_Phi(-30.0000001) - log_Phi(-29.9999999)) < 1e-5)
    # gradient against finite differences
    rng = random.Random("pw50|selftest")
    n = 12
    x = [rng.random() for _ in range(n)]
    comps = [(rng.randrange(n), rng.randrange(n)) for _ in range(60)]
    comps = [(w, l) for w, l in comps if w != l]
    s = 0.1
    g, wts = grad_and_weights(x, comps, s)
    h = 1e-6
    errs = []
    for i in range(n):
        xp = list(x); xp[i] += h
        xm = list(x); xm[i] -= h
        fd = (objective(xp, comps, s) - objective(xm, comps, s)) / (2 * h)
        errs.append(abs(fd - g[i]) / max(1.0, abs(g[i])))
    check("gradient matches finite differences (max rel err %.1e)" % max(errs), max(errs) < 1e-5)
    # Hessian-vector product against finite differences of the gradient
    v = [rng.gauss(0, 1) for _ in range(n)]
    hv = hess_vec(v, comps, wts)
    xp = [a + h * b for a, b in zip(x, v)]
    xm = [a - h * b for a, b in zip(x, v)]
    gp, _ = grad_and_weights(xp, comps, s)
    gm, _ = grad_and_weights(xm, comps, s)
    fdh = [-(a - b) / (2 * h) for a, b in zip(gp, gm)]
    herr = max(abs(a - b) / max(1.0, abs(a)) for a, b in zip(hv, fdh))
    check("Hessian-vector product matches finite differences (max rel err %.1e)" % herr, herr < 1e-4)
    # the fit reaches a stationary point
    xf, it, conv, capped = fit([0.5] * n, comps, s)
    gf, _ = grad_and_weights(xf, comps, s)
    check("fit converges to zero gradient (max |g| %.1e, %d Newton steps)" % (max(map(abs, gf)), it),
          conv and max(map(abs, gf)) < 1e-6 and capped == 0)
    # a passage that wins every comparison stays finite under the prior
    comps2 = [(0, j) for j in range(1, n)] * 3
    xf2, _, conv2, _ = fit([0.5] * n, comps2, 0.05)
    check("all-wins passage finite", conv2 and all(math.isfinite(a) for a in xf2))
    # pairings: perfect matchings, Swiss avoids repeats while possible
    nn = 60
    rngp = random.Random("pw50|selftest|pair")
    est = [rngp.random() for _ in range(nn)]
    met = [set() for _ in range(nn)]
    allok = True
    reps_total = 0
    for rnd in range(32):
        pairs, reps = swiss_matching(est, met, rngp) if rnd else (random_matching(nn, rngp), 0)
        flat = [i for p in pairs for i in p]
        allok = allok and sorted(flat) == list(range(nn))
        reps_total += reps
        for i, j in pairs:
            met[i].add(j); met[j].add(i)
    check("every round is a perfect matching (N = 60, 32 rounds)", allok)
    check("Swiss repeats counted (%d over 32 rounds at N = 60)" % reps_total, reps_total >= 0)
    rm = random_matching(nn, rngp)
    check("random matching is perfect", sorted(i for p in rm for i in p) == list(range(nn)))
    # determinism: the same task twice gives identical estimates (no metric printed)
    a = one_run(truth_for(20, 0), [0.0] * 20, 0.1, "adaptive", "selftest|det")
    b = one_run(truth_for(20, 0), [0.0] * 20, 0.1, "adaptive", "selftest|det")
    check("deterministic adaptive run", all(a[m][0] == b[m][0] for m in M_GRID))
    check("prefix property: m=2 snapshot holds the first 2 rounds (count %d)" % a[2][1]["comparisons"],
          a[2][1]["comparisons"] == 20 and a[32][1]["comparisons"] == 320)
    c = one_run(truth_for(20, 0), [0.0] * 20, 0.1, "adaptive", "selftest|det", (2, 4))
    check("a run stopped at m = 4 equals the longer run's m = 2 and m = 4 snapshots",
          all(c[m][0] == a[m][0] for m in (2, 4)))
    print("SELFTEST", "OK" if ok else "FAILED")
    return ok


def main():
    if "--selftest" in sys.argv:
        sys.exit(0 if selftest() else 1)
    header()
    if "--timing" in sys.argv:
        t0 = time.time()
        run_task(("main", (200, 0.05, "adaptive", 0)))
        print("timing: one task (N = 200, s = 0.05, adaptive, replicate 0, two runs to m = 128): %.1f s; "
              "no metric printed" % (time.time() - t0))
        return
    tasks = all_tasks()
    workers = max(1, min(8, (os.cpu_count() or 2) - 1))
    print("tasks: %d; workers: %d" % (len(tasks), workers))
    sys.stdout.flush()
    t0 = time.time()
    with Pool(workers) as pool:
        results = pool.map(run_task, tasks, chunksize=1)
    wall = time.time() - t0
    summ = summarise(results)
    print_report(summ, wall)
    with open(REPORT, "w") as fh:
        json.dump({"tracker": "#50", "predictions_sha256": sha256_file(PRED),
                   "script_sha256": sha256_file(os.path.abspath(__file__)),
                   "cone_per_scale": CONE_PER_SCALE, "wall_s": wall, "summary": summ}, fh, indent=1,
                  sort_keys=True)
    print("wrote", REPORT)


if __name__ == "__main__":
    main()
