#!/usr/bin/env python3
"""Analysis for failures2.py (agent-written, 2026-11-11). Procedure fixed in notes/FAILURES2-PRESTATED.md.
Usage: python3 failures2_analyze.py <runs.json>"""
import sys, json, math, random

MEAS_BINS = 9            # last 45,000 meetings of the 60,000-meeting challenge
NBOOT = 400


def mean(v):
    return sum(v) / len(v) if v else float("nan")


def median(v):
    v = sorted(v); n = len(v)
    if n == 0:
        return float("nan")
    return v[n // 2] if n % 2 else 0.5 * (v[n // 2 - 1] + v[n // 2])


def rate(run, k):
    b = run["ch"][-MEAS_BINS:]
    tot = sum(sum(x) for x in b)
    return sum(x[k] for x in b) / tot if tot else 0.0


def tipped(run, at_bin=-1):
    b = run["ch"][at_bin]
    return b[0] / max(1, sum(b)) < 0.5


def leak(by, m=3, k=1):
    """Median use of name k (1 rival, 2 third) among failed challenges at minority m, minus the same with none."""
    a = [rate(r, k) for r in by.get(m, []) if not tipped(r)]
    b = [rate(r, k) for r in by.get(0, [])]
    if not a or not b:
        return float("nan"), 0
    return median(a) - median(b), len(a)


def leak_with_unc(by, rng, m=3, k=1):
    v, n = leak(by, m, k)
    bs = []
    for _ in range(NBOOT):
        rb = {mm: [rng.choice(rs) for _ in rs] for mm, rs in by.items() if mm in (0, m)}
        x, _n = leak(rb, m, k)
        if x == x:
            bs.append(x)
    mu = mean(bs); sd = math.sqrt(mean([(x - mu) ** 2 for x in bs])) if bs else float("nan")
    return v, sd, n


def tip_size(by, at_bin=-1):
    """Minority size at which half the runs tip: first crossing of one half on the monotonised fractions."""
    ms = sorted(m for m in by if m > 0)
    fr = [mean([1.0 if tipped(r, at_bin) else 0.0 for r in by[m]]) for m in ms]
    w = [len(by[m]) for m in ms]
    # pool adjacent violators (non-decreasing)
    blocks = [[fr[i] * w[i], w[i], [i]] for i in range(len(ms))]
    i = 0
    while i < len(blocks) - 1:
        if blocks[i][0] / blocks[i][1] > blocks[i + 1][0] / blocks[i + 1][1] + 1e-12:
            blocks[i][0] += blocks[i + 1][0]; blocks[i][1] += blocks[i + 1][1]; blocks[i][2] += blocks[i + 1][2]
            del blocks[i + 1]
            i = max(i - 1, 0)
        else:
            i += 1
    iso = [0.0] * len(ms)
    for s, ww, idx in blocks:
        for j in idx:
            iso[j] = s / ww
    if iso[0] >= 0.5:
        return float(ms[0])
    for j in range(1, len(ms)):
        if iso[j - 1] < 0.5 <= iso[j]:
            return ms[j - 1] + (0.5 - iso[j - 1]) / (iso[j] - iso[j - 1]) * (ms[j] - ms[j - 1])
    return float("inf")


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
    rx, ry = rank(xs), rank(ys)
    mx, my = mean(rx), mean(ry)
    sxx = sum((a - mx) ** 2 for a in rx); syy = sum((b - my) ** 2 for b in ry)
    return sum((a - mx) * (b - my) for a, b in zip(rx, ry)) / math.sqrt(sxx * syy) if sxx > 0 and syy > 0 else float("nan")


def fit_line(xs, ys):
    mx, my = mean(xs), mean(ys)
    sxx = sum((x - mx) ** 2 for x in xs)
    if sxx == 0:
        return my, 0.0
    b = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sxx
    return my - b * mx, b


def decay_time(runs, base):
    """Mean time (meetings) the pooled excess use of the rival name lasts after release, over the first 2,000."""
    nb = min(40, len(runs[0]["rec"]))
    num = den = 0.0
    for k in range(nb):
        tot = sum(sum(r["rec"][k]) for r in runs); y = sum(r["rec"][k][1] for r in runs)
        ex = (y / tot - base) if tot else 0.0
        num += ex * (k + 0.5) * 50; den += ex
    return num / den if den > 0 else None


def fmt(v):
    if v is None or v != v:
        return "  n/a"
    if v == float("inf"):
        return " none"
    return f"{v:5.1f}"


def main():
    runs = json.load(open(sys.argv[1]))
    dropped = [r for r in runs if r["settle_share"] < 0.9]
    runs = [r for r in runs if r["settle_share"] >= 0.9]
    print(f"runs kept {len(runs)}, dropped for not settling {len(dropped)}")
    conds = []
    for r in runs:
        c = (r["fam"], r["lam"], r["g"])
        if c not in conds:
            conds.append(c)
    rng = random.Random(2026)
    rows = []
    print("Leak = unforced agents' extra use of the rival name (per thousand choices), failed challenges only, medians.")
    print(f"{'kind':6s} {'match':>5s} {'rival+':>6s} | leak at 3  +-unc  (n failed) | leak at 2 | third name at 3 | tip size 60k (half A / half B) | tip 15k | decay after release (minority 3) | tipped share at 3")
    for c in conds:
        by = {}
        for r in runs:
            if (r["fam"], r["lam"], r["g"]) == c:
                by.setdefault(r["m"], []).append(r)
        L, U, n = leak_with_unc(by, rng, 3, 1)
        L2, _n2 = leak(by, 2, 1)
        L3rd, _n3 = leak(by, 3, 2)
        tt = tip_size(by)
        ha = tip_size({m: [r for r in rs if r["seed"] % 2 == 0] for m, rs in by.items()})
        hb = tip_size({m: [r for r in rs if r["seed"] % 2 == 1] for m, rs in by.items()})
        t15 = tip_size(by, at_bin=2)
        base = mean([sum(x[1] for x in r["ch"][-MEAS_BINS:]) / sum(sum(x) for x in r["ch"][-MEAS_BINS:]) for r in by[0]])
        dt = decay_time([r for r in by[3] if not tipped(r)], base) if n else None
        f3 = mean([1.0 if tipped(r) else 0.0 for r in by[3]])
        score = L if (L == L and L >= 2 * U) else U       # "at most this small"
        rows.append(dict(c=c, L=L, U=U, n=n, score=score, tt=tt, ha=ha, hb=hb, t15=t15, L3rd=L3rd, dt=dt))
        print(f"{c[0]:6s} {c[1]:5.2f} {c[2]:6.1f} | {L*1000:8.2f} {U*1000:6.2f}  ({n:2d})       | {L2*1000:8.2f}  | {L3rd*1000:8.2f}        | {fmt(tt)}  ({fmt(ha)} / {fmt(hb)})         | {fmt(t15)}   | {fmt(dt)}                            | {f3:.2f}")
    print()
    CAP = 21.0
    cap = lambda v: CAP if (v == float("inf") or v > CAP) else v
    rel = spearman([cap(r["ha"]) for r in rows], [cap(r["hb"]) for r in rows])
    few = [r for r in rows if r["n"] < 20]
    print(f"Reliability of the true tipping sizes (two halves of the runs): rank agreement {rel:.2f} (needs 0.85)")
    print(f"Conditions with fewer than 20 failed challenges at a minority of 3: {len(few)} (more than 2 makes the run uninformative)")
    use = [r for r in rows if r["n"] >= 20]
    xs = [r["score"] for r in use]; ys = [cap(r["tt"]) for r in use]
    rho = spearman(xs, ys)
    # leave-one-out: straight line in log(leak) against the average of the others
    miss_fit = []; miss_avg = []
    for i in range(len(use)):
        ox = [math.log(xs[j]) for j in range(len(use)) if j != i]; oy = [ys[j] for j in range(len(use)) if j != i]
        a, b = fit_line(ox, oy)
        miss_fit.append(abs(a + b * math.log(xs[i]) - ys[i])); miss_avg.append(abs(mean(oy) - ys[i]))
    print(f"Rank agreement, leak at 3 against true tipping size, {len(use)} conditions: {rho:.2f} (pass needs -0.70 or stronger)")
    print(f"Typical miss predicting each condition from the others: from the leak {median(miss_fit):.2f} agents; from the others' average {median(miss_avg):.2f} agents")
    undecided = rel < 0.85 or len(few) > 2
    verdict = "UNINFORMATIVE" if undecided else ("PASS" if (rho <= -0.7 and median(miss_fit) < median(miss_avg)) else "FAIL")
    print(f"OUTCOME BY THE PRE-STATED RULES: {verdict}")
    print()
    print("Reported alongside (does not decide):")
    for fam in ("habit", "plan"):
        u = [r for r in use if r["c"][0] == fam]
        print(f"  within {fam}: rank agreement {spearman([r['score'] for r in u], [cap(r['tt']) for r in u]):.2f} over {len(u)} conditions")
    for lam in (1.0, 0.8, 0.65):
        u = [r for r in use if r["c"][1] == lam]
        print(f"  within matching pays {lam:.2f}: rank agreement {spearman([r['score'] for r in u], [cap(r['tt']) for r in u]):.2f} over {len(u)} conditions")
    right = 0; pairs = 0
    for fam in ("habit", "plan"):
        for lam in (1.0, 0.8, 0.65):
            a = [r for r in rows if r["c"] == (fam, lam, 0.0)]; b = [r for r in rows if r["c"] == (fam, lam, 0.5)]
            if a and b:
                a, b = a[0], b[0]; pairs += 1
                ok = b["score"] > a["score"]; right += ok
                print(f"  pair {fam} {lam:.2f}: plain rival tips at {fmt(a['tt'])}, leak {a['L']*1000:.2f}; attractive rival tips at {fmt(b['tt'])}, leak {b['L']*1000:.2f}  -> larger leak for the attractive rival: {'yes' if ok else 'no'}")
    print(f"  attractive rival shows the larger leak in {right} of {pairs} pairs")
    print(f"  rank agreement of leak at 3 with tipping size after 15,000 meetings: {spearman(xs, [cap(r['t15']) for r in use]):.2f}")


if __name__ == "__main__":
    main()
