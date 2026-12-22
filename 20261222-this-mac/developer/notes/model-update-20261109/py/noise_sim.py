"""Runs NOISY-FIELD-SIMULATION-PLAN.md exactly as declared (sha256 in NOISY-FIELD-SIMULATION-PLAN.sha256).
Agent-written 2026-11-09. Standard library only.
Usage: python3 -E -s -B noise_sim.py OUTDIR            the declared run (checks the plan's sha256 first)
       python3 -E -s -B noise_sim.py OUTDIR --smoke    2 seeds at an undeclared beta = 7, for testing the code"""
import cmath
import hashlib
import json
import math
import os
import random
import sys
import time

from field_law import ThresholdField
from field_law_stochastic import StochasticThresholdField
from field_sim import ORDER, QUADRANTS, S_END, TRIG, f1, quad_series
from motion import chi2_upper, detailed_balance_violation, entropy_production, markov_order_G2_counts, stationary

HERE = os.path.dirname(os.path.abspath(__file__))
PLAN = os.path.join(HERE, "..", "NOISY-FIELD-SIMULATION-PLAN.md")
PLAN_SHA = os.path.join(HERE, "..", "NOISY-FIELD-SIMULATION-PLAN.sha256")

BETAS = [20.0, 10.0, 6.0, 4.0]
SEEDS = list(range(200))
CONDS = {"C1": (0.5, 0.0), "C2": (0.0, 0.0), "C3": (0.5, 0.3)}
WINDOWS = [25, 50, 100, 200, 290]
BLOCKS = [1, 3, 6, 12]
EPS = [0.0, 0.2]
MAXLAG = 48
NBOOT = 2000
LO, HI = TRIG, S_END                       # the analysis window, moments 10..300 inclusive (291 moments)
QV = {"outer": 1 + 0j, "output": 1j, "inner": -1 + 0j, "input": -1j}       # compass angles 0, 90, 180, 270
DOM = ["outer", "output", "inner", "input", "quiet", "tie"]
DOMV = [1 + 0j, 1j, -1 + 0j, -1j, 0j, 0j]
CELLV = [cmath.exp(2j * math.pi * j / 24) for j in range(24)]


# ------------------------------------------------------------------ one run
def fsummary(history):
    """F1, F2 and p exactly as field_sim.run_C computes them."""
    qM = quad_series(history["M"])
    totM = [sum(r) for r in history["M"]]
    totK = [sum(r) for r in history["K"]]
    sustained = all(any(qM[q][s] >= 1 for s in range(58, 83)) for q in ORDER)
    arr, ok = f1(qM, 1, sustained)
    firstM = next((s for s in range(TRIG, len(totM)) if totM[s] > 0), None)
    firstK = next((s for s in range(TRIG, len(totK)) if totK[s] > 0), None)
    after = sum(totM[TRIG:]) + sum(totK[TRIG:])
    late = sum(totM[110:]) + sum(totK[110:])
    F2 = firstK is not None and firstM is not None and firstK > firstM and sum(totK) > 0
    return dict(F1=ok, arrival=arr, F2=F2, p=(late / after if after else None), late=late, all=after,
                totM=totM, totK=totK, qM=qM)


def codings(history, qM):
    n = len(history["M"])
    cell = [sum(CELLV[j] for j, a in enumerate(row) if a) for row in history["M"]]
    quad = [sum(qM[q][s] * QV[q] for q in QUADRANTS) for s in range(n)]
    dom = []
    for s in range(n):
        c = [qM[q][s] for q in DOM[:4]]
        mx = max(c)
        if mx == 0:
            dom.append(4)
        elif c.count(mx) > 1:
            dom.append(5)
        else:
            dom.append(c.index(mx))
    return cell, quad, dom


def corr_sums(x, maxlag):
    m = len(x)
    return [sum(x[s].conjugate() * x[s + t] for s in range(m - t)) for t in range(maxlag + 1)], \
           [m - t for t in range(maxlag + 1)]


def blocks(x, b):
    return [sum(x[i * b:(i + 1) * b]) for i in range(len(x) // b)]


def lag1(x):
    return sum(x[i].conjugate() * x[i + 1] for i in range(len(x) - 1)), max(len(x) - 1, 0)


def call(num):
    if num == 0 or num.imag == 0:
        return "none"
    return "loop" if num.imag < 0 else "against"


def cx(z):
    return [z.real, z.imag]


def analyse(history, seed):
    fs = fsummary(history)
    cell, quad, dom = codings(history, fs["qM"])
    wc, wq, wd = cell[LO:HI + 1], quad[LO:HI + 1], dom[LO:HI + 1]
    rng_e = random.Random(1_000_000 + seed)
    dom_eps = {0.0: wd}
    for e in EPS:
        if e > 0:
            dom_eps[e] = [rng_e.randrange(6) if rng_e.random() < e else d for d in wd]
    rec = dict(F1=fs["F1"], arrival=fs["arrival"], F2=fs["F2"], p=fs["p"], late=fs["late"], all=fs["all"],
               totM_sum=sum(fs["totM"]),
               M_all=sum(fs["totM"][TRIG:]), K_all=sum(fs["totK"][TRIG:]),
               M_late=sum(fs["totM"][110:]), K_late=sum(fs["totK"][110:]))
    nc, pc = corr_sums(wc, MAXLAG)
    nq, pq = corr_sums(wq, MAXLAG)
    rec["cellC"] = [cx(z) for z in nc]
    rec["cellP"] = pc
    rec["quadC"] = [cx(z) for z in nq]
    rec["quadP"] = pq
    rec["blockC"], rec["blockP"], rec["blockCall"] = {}, {}, {}
    for b in BLOCKS:
        z, k = lag1(blocks(wq, b))
        rec["blockC"][str(b)] = cx(z)
        rec["blockP"][str(b)] = k
        xb = blocks(wq, b)
        nb, _ = corr_sums(xb, min(MAXLAG, len(xb) - 1))
        rec["blockCall"][str(b)] = [cx(v) for v in nb]
    ndv, pdv = corr_sums([DOMV[d] for d in wd], MAXLAG)
    rec["domC"] = [cx(z) for z in ndv]
    rec["domP"] = pdv
    nde, _ = corr_sums([DOMV[d] for d in dom_eps[0.2]], MAXLAG)
    rec["domEC"] = [cx(z) for z in nde]
    pairs6 = [[0] * 6 for _ in range(6)]
    for a, b in zip(wd, wd[1:]):
        pairs6[a][b] += 1
    rec["pairs6"] = pairs6
    trip = {}
    for a, b, c in zip(wd, wd[1:], wd[2:]):
        trip[f"{a},{b},{c}"] = trip.get(f"{a},{b},{c}", 0) + 1
    rec["trip"] = trip
    rec["occ"] = [wd.count(i) for i in range(6)]
    calls = {}
    for W in WINDOWS:
        for b in BLOCKS:
            calls[f"quad|{W}|{b}"] = call(lag1(blocks(wq[:W], b))[0])
        for e in EPS:
            calls[f"dom|{W}|{e}"] = call(lag1([DOMV[d] for d in dom_eps[e][:W]])[0])
    rec["calls"] = calls
    return rec, fs


def run_one(chi, load, trig, beta, seed):
    f = StochasticThresholdField(chi=chi, load=load, trigger=(TRIG, 0, 2.0) if trig else None, beta=beta, seed=seed)
    for _ in range(S_END):
        f.step()
    return f.history


# ------------------------------------------------------------------ pooled statistics and the bootstrap
def zsum(recs, key, t):
    return complex(sum(r[key][t][0] for r in recs), sum(r[key][t][1] for r in recs))


def pooled_C1(recs, key):
    P = sum(r[key.replace("C", "P")][1] for r in recs)
    z = zsum(recs, key, 1)
    return z / P if P else 0j


def fitted_chain(recs):
    cnt = [[sum(r["pairs6"][a][b] for r in recs) for b in range(6)] for a in range(6)]
    P = []
    for row in cnt:
        t = sum(row)
        P.append([c / t for c in row] if t else [1 / 6] * 6)
    occ = [sum(r["occ"][i] for r in recs) for i in range(6)]
    return cnt, P, occ


def turn_retention(recs):
    nums = [zsum(recs, "domC", t) for t in range(MAXLAG + 1)]
    pairs = [sum(r["domP"][t] for r in recs) for t in range(MAXLAG + 1)]
    C = [nums[t] / pairs[t] if pairs[t] else 0j for t in range(MAXLAG + 1)]
    if C[0].real <= 0:
        return None
    prev, tau = 0.0, None
    for t in range(1, MAXLAG + 1):
        if C[t] == 0:
            break
        ph = cmath.phase(C[t])
        u = ph + 2 * math.pi * round((prev - ph) / (2 * math.pi))
        prev = u
        if u <= -2 * math.pi:
            tau = t
            break
    if tau is None:
        return dict(tau=None, unwrapped_at_stop=prev)
    _, P, occ = fitted_chain(recs)
    tot = sum(occ)
    pi = [o / tot for o in occ]
    f = DOMV[:]
    for _ in range(tau):
        f = [sum(P[x][y] * f[y] for y in range(6)) for x in range(6)]
    cfit_tau = sum(pi[x] * DOMV[x].conjugate() * f[x] for x in range(6))
    cfit_0 = sum(pi[x] * abs(DOMV[x]) ** 2 for x in range(6))
    try:
        ps = stationary(P)
        cs0 = sum(ps[x] * abs(DOMV[x]) ** 2 for x in range(6))
        cst = sum(ps[x] * DOMV[x].conjugate() * f[x] for x in range(6))
        rho_fit_stat = abs(cst) / cs0 if cs0 > 0 else None
    except ZeroDivisionError:
        rho_fit_stat = None
    return dict(tau=tau, rho_obs=abs(C[tau]) / C[0].real, rho_fit=abs(cfit_tau) / cfit_0,
                rho_fit_stationary=rho_fit_stat)


def pooled_G2(recs):
    n3 = {}
    for r in recs:
        for k, v in r["trip"].items():
            key = tuple(int(x) for x in k.split(","))
            n3[key] = n3.get(key, 0) + v
    G2, df = markov_order_G2_counts(n3)
    return G2, df, chi2_upper(df)


def irreversibility(recs):
    cnt, P, _ = fitted_chain(recs)
    oneway = sum(1 for a in range(6) for b in range(6) if a != b and cnt[a][b] > 0 and cnt[b][a] == 0)
    try:
        pi = stationary(P)
        return dict(violation=detailed_balance_violation(P, pi), entropy_production=entropy_production(P, pi),
                    oneway_transitions=oneway, stationary=pi)
    except ZeroDivisionError:
        return dict(violation=None, entropy_production=None, oneway_transitions=oneway, stationary=None,
                    note="no unique stationary law for the fitted chain")


def interval(vals):
    v = sorted(vals)
    n = len(v)
    return [v[int(0.025 * n)], v[min(n - 1, int(math.ceil(0.975 * n)) - 1)]]


def boot(stat, groups, rng, nboot):
    out = []
    for _ in range(nboot):
        rs = [[g[rng.randrange(len(g))] for _ in g] for g in groups]
        out.append(stat(*rs))
    return out


# ------------------------------------------------------------------ main
def main():
    out = sys.argv[1]
    smoke = "--smoke" in sys.argv
    betas, seeds, nboot = ([7.0], [0, 1], 20) if smoke else (BETAS, SEEDS, NBOOT)
    os.makedirs(out, exist_ok=True)
    sha = hashlib.sha256(open(PLAN, "rb").read()).hexdigest()
    recorded = open(PLAN_SHA).read().split()[0]
    if not smoke and sha != recorded:
        sys.exit(f"plan sha256 {sha} does not match the recorded {recorded}; not running")
    t0 = time.time()
    det = {}
    for c, (chi, load) in CONDS.items():
        for trig in (True, False):
            f = ThresholdField(chi=chi, load=load, trigger=(TRIG, 0, 2.0) if trig else None)
            for _ in range(S_END):
                f.step()
            det[(c, trig)] = f.history
    runs, seed0, series = [], {}, {}
    for beta in betas:
        for c, (chi, load) in CONDS.items():
            for k in seeds:
                for trig in (True, False):
                    h = run_one(chi, load, trig, beta, k)
                    rec, fs = analyse(h, k)
                    rec.update(cond=c, twin=not trig, beta=beta, seed=k, identical=(h == det[(c, trig)]))
                    runs.append(rec)
                    if k == seeds[0]:
                        seed0[f"{c}{'' if trig else 'b'}|{beta}"] = h
                    if c == "C1" and trig:
                        series[(beta, k)] = (fs["totM"], fs["totK"])
        print(f"beta {beta} done at {time.time() - t0:.0f} s", flush=True)
    rng = random.Random(20261109)
    sel = lambda c, beta, twin=False: [r for r in runs if r["cond"] == c and r["beta"] == beta and r["twin"] == twin]
    ev = dict(plan_sha256=sha, recorded_sha256=recorded, smoke=smoke, seeds=len(seeds), betas=betas, nboot=nboot,
              runner_notes=[
                  "B3: pi-hat in C_fit is the empirical occupancy of the pooled dominant sequence over the window, so "
                  "C_fit(0) = C_obs(0); the plan wrote pi-hat without saying stationary or empirical.",
                  "B1 with coding error: errors are defined on the dominant coding (plan section 2), so the eps rows "
                  "of B1 use the dominant lean; the quadrant-lean rows have eps = 0.",
                  "Bootstrap values that are undefined count against the criterion: in A4 a resample whose "
                  "denominator is <= 0 (the trigger adds no activity over its twin, so attributable persistence "
                  "has no meaning) and in B3 a resample with no full turn. The A4 literal formula (undefined only "
                  "at a zero denominator) and the counts of such resamples are reported beside it.",
                  "B3 also reports rho_fit under the fitted chain's stationary law; the primary uses the occupancy.",
                  "B2's -11 degree target is the plan's own derived -11.3.",
                  "A5 pools the C1 trigger runs, pairing M at s with K at s + lag for s in 10..300 - lag within runs.",
                  "The 66 tests are run by hand before the run; the runner checks the plan's sha256."],
              A={}, B={}, sanity={}, reference_beta_inf={})
    for beta in betas:
        A = {}
        c2 = sel("C2", beta)
        vals = boot(lambda g: pooled_C1(g, "cellC").imag, [c2], rng, nboot)
        A["A1"] = dict(im_C1=pooled_C1(c2, "cellC").imag, interval=interval(vals))
        A["A1"]["pass"] = A["A1"]["interval"][0] <= 0 <= A["A1"]["interval"][1]
        A["A2"] = {}
        for c in ("C1", "C3"):
            g = sel(c, beta)
            z = pooled_C1(g, "cellC")
            vals = boot(lambda g_: cmath.phase(pooled_C1(g_, "cellC")) if pooled_C1(g_, "cellC") != 0 else math.inf,
                        [g], rng, nboot)
            iv = interval(vals)
            A["A2"][c] = dict(rotation_cells_per_moment=(cmath.phase(z) / (math.pi / 12)) if z else None,
                              interval_cells=[v / (math.pi / 12) for v in iv], **{'pass': iv[1] < 0})
        frac = lambda g: sum(1 for r in g if r["F1"]) / len(g)
        g1, g2, g3 = sel("C1", beta), sel("C2", beta), sel("C3", beta)
        vals = boot(lambda a, b: frac(a) - frac(b), [g1, g2], rng, nboot)
        A["A3"] = dict(F1_frac={"C1": frac(g1), "C2": frac(g2), "C3": frac(g3)}, diff_interval=interval(vals),
                       applies=beta in (20.0, 10.0))
        A["A3"]["pass"] = A["A3"]["diff_interval"][0] > 0 if A["A3"]["applies"] else None

        def pattr(pairs, literal=False):
            num = sum(t["late"] - w["late"] for t, w in pairs)
            den = sum(t["all"] - w["all"] for t, w in pairs)
            if literal:
                return num / den if den != 0 else None
            return num / den if den > 0 else None

        def pden(pairs):
            return sum(t["all"] - w["all"] for t, w in pairs)
        pr = {}
        for c in ("C1", "C3"):
            tw = {r["seed"]: r for r in sel(c, beta, True)}
            pr[c] = [(r, tw[r["seed"]]) for r in sel(c, beta)]
        d = lambda a, b: (pattr(b) - pattr(a)) if (pattr(a) is not None and pattr(b) is not None) else -math.inf
        dl = lambda a, b: (pattr(b, True) - pattr(a, True)) if (pattr(a, True) is not None and pattr(b, True) is not None) else -math.inf
        vals = boot(d, [pr["C1"], pr["C3"]], rng, nboot)
        vals_l = boot(dl, [pr["C1"], pr["C3"]], rng, nboot)
        dn = boot(lambda a, b: (pden(a) <= 0) + 2 * (pden(b) <= 0), [pr["C1"], pr["C3"]], rng, nboot)
        point = d(pr["C1"], pr["C3"])
        A["A4"] = dict(p_attr={"C1": pattr(pr["C1"]), "C3": pattr(pr["C3"])},
                       denominators={"C1": pden(pr["C1"]), "C3": pden(pr["C3"])},
                       diff=None if point == -math.inf else point,
                       diff_interval=interval(vals), undefined_resamples=sum(1 for v in vals if v == -math.inf),
                       resamples_with_denominator_le_0={"C1": sum(1 for v in dn if v & 1), "C3": sum(1 for v in dn if v & 2)},
                       literal_formula=dict(p_attr={"C1": pattr(pr["C1"], True), "C3": pattr(pr["C3"], True)},
                                            diff_interval=interval(vals_l)),
                       predicted=beta in (20.0, 10.0))
        A["A4"]["pass"] = A["A4"]["diff_interval"][0] > 0
        xs, ys = {}, {}
        best = None
        for lag in range(25):
            X, Y = [], []
            for k in seeds:
                tm, tk = series[(beta, k)]
                for s in range(LO, HI + 1 - lag):
                    X.append(tm[s])
                    Y.append(tk[s + lag])
            mx, my = sum(X) / len(X), sum(Y) / len(Y)
            sxy = sum((a - mx) * (b - my) for a, b in zip(X, Y))
            sxx = sum((a - mx) ** 2 for a in X)
            syy = sum((b - my) ** 2 for b in Y)
            r_ = sxy / math.sqrt(sxx * syy) if sxx and syy else None
            xs[lag] = r_
            if r_ is not None and (best is None or r_ > xs[best]):
                best = lag
        A["A5"] = dict(F2_frac=sum(1 for r in g1 if r["F2"]) / len(g1), best_lag=best, corr_by_lag=xs)
        ev["A"][str(beta)] = A

        B = {}
        table = {}
        for c in CONDS:
            g = sel(c, beta)
            for key in g[0]["calls"]:
                n_loop = sum(1 for r in g if r["calls"][key] == "loop")
                n_ag = sum(1 for r in g if r["calls"][key] == "against")
                table[f"{c}|{key}"] = dict(loop=n_loop / len(g), against=n_ag / len(g))
        minW = None
        for W in WINDOWS:
            if table[f"C3|quad|{W}|1"]["loop"] >= 0.8 and 0.4 <= table[f"C2|quad|{W}|1"]["loop"] <= 0.6:
                minW = W
                break
        B["B1"] = dict(fractions=table, min_episode_length=minW)
        g3 = sel("C3", beta)
        rot = {}
        for b in BLOCKS:
            z = complex(sum(r["blockC"][str(b)][0] for r in g3), sum(r["blockC"][str(b)][1] for r in g3))
            rot[b] = math.degrees(cmath.phase(z)) if z else None
        target = {1: -11.3, 3: -45.0, 6: -90.0}
        ok = all(rot[b] is not None and abs(rot[b] - target[b]) <= 15 for b in (1, 3, 6)) and \
            rot[12] is not None and abs(abs(rot[12]) - 180) <= 15
        B["B2"] = dict(per_block_rotation_deg=rot, targets_deg={1: -11.3, 3: -45.0, 6: -90.0, 12: "+-180"}, applies=beta == 20.0, **{"pass": ok if beta == 20.0 else None})
        B["B3"] = {}
        for c in CONDS:
            g = sel(c, beta)
            G2, df, crit = pooled_G2(g)
            tr = turn_retention(g)
            entry = dict(G2=G2, df=df, chi2_999=crit, turn=tr)
            if c == "C3" and beta in (20.0, 10.0):
                def diff(g_):
                    t_ = turn_retention(g_)
                    return (t_["rho_obs"] - t_["rho_fit"]) if t_ and t_.get("tau") else -math.inf
                vals = boot(diff, [g], rng, nboot)
                iv = interval(vals)
                entry.update(diff_interval=iv, undefined_resamples=sum(1 for v in vals if v == -math.inf),
                             **{'pass': (G2 > crit) and iv[0] > 0})
            if c == "C2":
                entry["no_turn"] = (tr is None) or (tr.get("tau") is None)
            B["B3"][c] = entry
        B["B4"] = {c: irreversibility(sel(c, beta)) for c in CONDS}
        ev["B"][str(beta)] = B
        ev["sanity"][str(beta)] = dict(
            twin_M_activity={c: sum(r["totM_sum"] for r in sel(c, beta, True)) for c in CONDS},
            identical_to_deterministic={c: sum(1 for r in sel(c, beta) if r["identical"]) / len(sel(c, beta))
                                        for c in CONDS})
    # the beta = infinity reference: the 11:13 run's saved histories, through the same estimators
    ref_path = os.path.join(HERE, "..", "field-run", "C-histories.json")
    if not os.path.exists(ref_path):
        ev["reference_beta_inf"] = "skipped: field-run/C-histories.json not found"
        print("reference skipped: field-run/C-histories.json not found", flush=True)
    else:
        H = json.load(open(ref_path))
        for c in CONDS:
            rec, _ = analyse(H[c], 0)
            z = complex(*rec["cellC"][1])
            zq = complex(*rec["quadC"][1])
            ev["reference_beta_inf"][c] = dict(
                F1=rec["F1"], cell_rotation_cells=(cmath.phase(z) / (math.pi / 12)) if z else None,
                quad_rotation_deg=math.degrees(cmath.phase(zq)) if zq else None,
                block_rotation_deg={b: (math.degrees(cmath.phase(complex(*rec["blockC"][str(b)])))
                                        if complex(*rec["blockC"][str(b)]) else None) for b in BLOCKS},
                G2=pooled_G2([rec]), turn=turn_retention([rec]), identical_to_saved=(det[(c, True)] == H[c]))
    ev["seconds"] = time.time() - t0
    json.dump(ev, open(os.path.join(out, "evaluation.json"), "w"), indent=1, default=str)
    json.dump(runs, open(os.path.join(out, "runs.json"), "w"))
    json.dump(seed0, open(os.path.join(out, "histories-seed0.json"), "w"))
    print(json.dumps({k: ev[k] for k in ("A", "sanity", "reference_beta_inf")}, indent=1, default=str)[:20000])


if __name__ == "__main__":
    main()
