#!/usr/bin/env python3
"""Analysis for failures.py (agent-written, 2026-11-11). Procedure fixed in notes/FAILURES-PRESTATED.md.
Usage: python3 failures_analyze.py <runs.json>"""
import sys, json, math, random

N = 24
MEAS_BINS = 9          # the last 45,000 meetings of the challenge = last 9 bins of 5,000
NBOOT = 400


def rate(run, k, bins=None):
    """Unforced agents' use of name k (0 original, 1 rival, 2 third) over the measured stretch."""
    b = run["ch"][-MEAS_BINS:] if bins is None else bins
    tot = sum(sum(x) for x in b)
    return sum(x[k] for x in b) / tot if tot else 0.0


def tipped(run):
    last = run["ch"][-1]
    return last[0] / max(1, sum(last)) < 0.5


def mean(v):
    return sum(v) / len(v) if v else float("nan")


def se(v):
    if len(v) < 2:
        return float("nan")
    m = mean(v)
    return math.sqrt(sum((x - m) ** 2 for x in v) / (len(v) - 1) / len(v))


def spread(runs_by_m, m, k=1):
    """Mean excess use of name k at minority m over no minority, with its uncertainty."""
    a = [rate(r, k) for r in runs_by_m[m]]; b = [rate(r, k) for r in runs_by_m[0]]
    return mean(a) - mean(b), math.sqrt(se(a) ** 2 + se(b) ** 2)


def fit_line(xs, ys):
    n = len(xs)
    if n < 2:
        return None
    mx, my = mean(xs), mean(ys)
    sxx = sum((x - mx) ** 2 for x in xs)
    if sxx == 0:
        return None
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx
    return my - b * mx, b


def predict_A(e):
    """e: {1: spread, 2: spread, 3: spread}. Log-linear growth plus feedback from unforced defectors."""
    pts = [(m, math.log(v)) for m, v in e.items() if v > 0]
    f = fit_line([p[0] for p in pts], [p[1] for p in pts])
    if f is None:
        return None
    a, b = f
    if b <= 0:
        return float("inf")
    m = 0.0
    while m <= 60.0:
        s = 0.0; tip = False
        for _ in range(2000):
            arg = a + b * (m + (N - m) * s)
            s2 = math.exp(arg) if arg < 0 else 1.0
            if s2 >= 0.5:
                tip = True; break
            if abs(s2 - s) < 1e-12:
                break
            s = s2
        if tip:
            return m
        m += 0.1
    return float("inf")


def predict_B(e):
    pts = [(m, 1.0 / v) for m, v in e.items() if v > 0]
    f = fit_line([p[0] for p in pts], [p[1] for p in pts])
    if f is None:
        return None
    a, b = f
    return (-a / b) if b < 0 else float("inf")


def half_life(runs, base_rate):
    """Meetings after release until the pooled excess use of the rival name falls to half its starting value."""
    nb = len(runs[0]["rec"])
    ex = []
    for k in range(nb):
        tot = sum(sum(r["rec"][k]) for r in runs); y = sum(r["rec"][k][1] for r in runs)
        ex.append(y / tot - base_rate if tot else 0.0)
    start = ex[0]
    if start <= 0:
        return None
    for k, v in enumerate(ex):
        if v <= start / 2:
            return (k + 0.5) * 500
    return nb * 500.0


def true_threshold(runs_by_m):
    """Minority size at which half the runs tip (linear interpolation between tested sizes)."""
    ms = sorted(runs_by_m)
    fr = [(m, mean([1.0 if tipped(r) else 0.0 for r in runs_by_m[m]])) for m in ms]
    for (m0, f0), (m1, f1) in zip(fr, fr[1:]):
        if f0 < 0.5 <= f1:
            return m0 + (0.5 - f0) / (f1 - f0) * (m1 - m0) if f1 > f0 else m1
    if fr[0][1] >= 0.5:
        return fr[0][0]
    return float("inf")


def resample(runs_by_m, rng):
    return {m: [rng.choice(rs) for _ in rs] for m, rs in runs_by_m.items()}


def spearman(xs, ys):
    def rank(v):
        o = sorted(range(len(v)), key=lambda i: v[i]); r = [0.0] * len(v); i = 0
        while i < len(o):
            j = i
            while j < len(o) and v[o[j]] == v[o[i]]:
                j += 1
            for k in range(i, j):
                r[o[k]] = (i + j - 1) / 2.0
            i = j
        return r
    rx, ry = rank(xs), rank(ys); n = len(xs)
    mx, my = mean(rx), mean(ry)
    sxx = sum((a - mx) ** 2 for a in rx); syy = sum((b - my) ** 2 for b in ry)
    return sum((a - mx) * (b - my) for a, b in zip(rx, ry)) / math.sqrt(sxx * syy) if sxx > 0 and syy > 0 else float("nan")


def fmt(v):
    if v is None:
        return "   n/a"
    if v == float("inf"):
        return "  none"
    return f"{v:6.1f}"


def main():
    runs = json.load(open(sys.argv[1]))
    conds = []
    for r in runs:
        c = (r["fam"], r["lam"], r["tau"])
        if c not in conds:
            conds.append(c)
    rng = random.Random(12345)
    rows = []
    print("Spread = unforced agents' extra use of the rival name during the challenge, against no minority.")
    print(f"{'kind':6s} {'match pays':>10s} {'sharp':>6s} | {'settled':>7s} | spread at 1 (x1000)   at 2            at 3            third name at 3 | half-life after release at 1,2,3 | true tip [range] | A [range]      B      C")
    for c in conds:
        by = {}
        for r in runs:
            if (r["fam"], r["lam"], r["tau"]) == c:
                by.setdefault(r["m"], []).append(r)
        settled = mean([r["settle_share"] for rs in by.values() for r in rs])
        sp = {m: spread(by, m) for m in (1, 2, 3)}
        sp3 = spread(by, 3, k=2)
        e = {m: sp[m][0] for m in (1, 2, 3)}
        base = mean([rate(r, 1) for r in by[0]])
        hl = [half_life(by[m], base) for m in (1, 2, 3)]
        tt = true_threshold(by)
        A = predict_A(e); B = predict_B(e)
        rates = [(m, 1.0 / h) for m, h in zip((1, 2, 3), hl) if h]
        fC = fit_line([p[0] for p in rates], [p[1] for p in rates]) if len(rates) >= 2 else None
        C = None if fC is None else ((-fC[0] / fC[1]) if fC[1] < 0 else float("inf"))
        bt = []; bA = []
        for _ in range(NBOOT):
            rb = resample(by, rng)
            bt.append(true_threshold(rb))
            eb = {m: spread(rb, m)[0] for m in (1, 2, 3)}
            pa = predict_A(eb)
            bA.append(float("inf") if pa is None else pa)
        def rng_(v):
            v = sorted(v); lo = v[int(0.05 * len(v))]; hi = v[int(0.95 * len(v)) - 1]
            return f"[{fmt(lo).strip()}, {fmt(hi).strip()}]"
        detect3 = sp[3][0] > 2 * sp[3][1]
        rows.append(dict(c=c, tt=tt, A=A, B=B, C=C, detect3=detect3, detect1=sp[1][0] > 2 * sp[1][1]))
        print(f"{c[0]:6s} {c[1]:10.2f} {c[2]:6.2f} | {settled:7.3f} | " +
              "  ".join(f"{sp[m][0]*1000:6.2f} +-{sp[m][1]*1000:5.2f}" for m in (1, 2, 3)) +
              f"  {sp3[0]*1000:6.2f} +-{sp3[1]*1000:5.2f} | " +
              " ".join("  n/a" if h is None else f"{h:5.0f}" for h in hl) +
              f" | {fmt(tt)} {rng_(bt):14s} | {fmt(A)} {rng_(bA):14s} {fmt(B)} {fmt(C)}")
        fr = "  ".join(f"{m}:{mean([1.0 if tipped(r) else 0.0 for r in by[m]]):.2f}" for m in sorted(by))
        print(f"       share of runs tipped by minority size  {fr}")
    print()
    n = len(rows)
    nd3 = sum(1 for r in rows if r["detect3"]); nd1 = sum(1 for r in rows if r["detect1"])
    print(f"Rule 1. Spread at a minority of 3 distinguishable from zero in {nd3} of {n} conditions (at 1: {nd1} of {n}). Fails if 3 is detectable in half or fewer.")
    CAP = 30.0       # 'none' is scored as larger than any tested size
    def capped(v):
        return CAP if (v is None or v == float("inf") or v > CAP) else v
    tts = [capped(r["tt"]) for r in rows]
    for name in ("A", "B", "C"):
        ps = [capped(r[name]) for r in rows]
        rho = spearman(ps, tts)
        fin = [(p, t) for p, t in zip(ps, tts) if t < CAP]
        errs = sorted(abs(p - t) for p, t in fin)
        med = errs[len(errs) // 2] if errs else float("nan")
        both_none = sum(1 for p, t in zip(ps, tts) if t >= CAP and p >= CAP)
        n_none = sum(1 for t in tts if t >= CAP)
        print(f"Predictor {name}: rank agreement with true tipping size {rho:5.2f}; median miss where the group can be tipped {med:5.1f} agents (n {len(fin)}); "
              f"says 'none' in {both_none} of the {n_none} conditions where none up to 20 tips")
    fin_t = [t for t in tts if t < CAP]
    if fin_t:
        mt = mean(fin_t); errs = sorted(abs(t - mt) for t in fin_t)
        print(f"Baseline (same guess everywhere, the mean {mt:.1f}): median miss {errs[len(errs)//2]:.1f} agents")


if __name__ == "__main__":
    main()
