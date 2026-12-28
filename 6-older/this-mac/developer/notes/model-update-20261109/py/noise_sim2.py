"""Runs NOISY-FIELD-SIMULATION-PLAN-2.md exactly as declared (sha256 in NOISY-FIELD-SIMULATION-PLAN-2.sha256).
Agent-written 2026-11-09. Standard library only. Reuses noise_sim.py for everything the first plan defined.
Usage: python3 -E -s -B noise_sim2.py OUTDIR            the declared run (checks the plan's sha256 first)
       python3 -E -s -B noise_sim2.py OUTDIR --smoke    2 seeds at an undeclared beta = 7, for testing the code"""
import cmath
import hashlib
import json
import math
import os
import random
import sys
import time

from field_law import ring_dist
from noise_sim import (CONDS, DOMV, MAXLAG, NBOOT, S_END, TRIG, WINDOWS, analyse, interval, boot, fitted_chain,
                       pooled_G2, run_one, zsum)
from motion import stationary
import field_law_stochastic as fls

HERE = os.path.dirname(os.path.abspath(__file__))
PLAN = os.path.join(HERE, "..", "NOISY-FIELD-SIMULATION-PLAN-2.md")
PLAN_SHA = os.path.join(HERE, "..", "NOISY-FIELD-SIMULATION-PLAN-2.sha256")
BETAS = [20.0, 10.0, 6.0, 4.0]
SEEDS = list(range(1000, 1200))
OUTER = [21, 22, 23, 0, 1, 2]
FIRST = TRIG + 1                                  # the trigger's first firing is at moment 11


def trigger_cell(k):
    return OUTER[random.Random(2_000_000 + k).randrange(6)]


def lineage_survival(M, t):
    """D = (last moment the trigger's lineage fires) - 10; 0 if the trigger cell does not fire at moment 11."""
    if not M[FIRST][t]:
        return 0, False
    live, last = {t}, FIRST
    for s in range(FIRST + 1, len(M)):
        nxt = {j for j, a in enumerate(M[s]) if a and any(ring_dist(j, i, 24) <= 1 for i in live)}
        if not nxt:
            break
        live, last = nxt, s
    return last - TRIG, True


def time_to_quiet(M):
    for s in range(FIRST, len(M) - 23):
        if not any(any(M[u]) for u in range(s, s + 24)):
            return s
    return S_END


def pooled_dom(recs):
    nums = [zsum(recs, "domC", t) for t in range(MAXLAG + 1)]
    pairs = [sum(r["domP"][t] for r in recs) for t in range(MAXLAG + 1)]
    return [nums[t] / pairs[t] if pairs[t] else 0j for t in range(MAXLAG + 1)]


def turn(recs, sign):
    """Unwrap arg C(tau) lag by lag; the first lag at which it reaches sign * 2 pi, with rho_obs and rho_fit."""
    C = pooled_dom(recs)
    if C[0].real <= 0:
        return None
    prev, tau = 0.0, None
    for t in range(1, MAXLAG + 1):
        if C[t] == 0:
            break
        ph = cmath.phase(C[t])
        prev = ph + 2 * math.pi * round((prev - ph) / (2 * math.pi))
        if sign * prev >= 2 * math.pi:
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
    cfit = abs(sum(pi[x] * DOMV[x].conjugate() * f[x] for x in range(6))) / sum(pi[x] * abs(DOMV[x]) ** 2 for x in range(6))
    try:
        ps = stationary(P)
        cs = abs(sum(ps[x] * DOMV[x].conjugate() * f[x] for x in range(6))) / sum(ps[x] * abs(DOMV[x]) ** 2 for x in range(6))
    except ZeroDivisionError:
        cs = None
    return dict(tau=tau, rho_obs=abs(C[tau]) / C[0].real, rho_fit=cfit, rho_fit_stationary=cs)


def main():
    out = sys.argv[1]
    smoke = "--smoke" in sys.argv
    betas, seeds, nboot = ([7.0], [1000, 1001], 20) if smoke else (BETAS, SEEDS, NBOOT)
    os.makedirs(out, exist_ok=True)
    sha = hashlib.sha256(open(PLAN, "rb").read()).hexdigest()
    recorded = open(PLAN_SHA).read().split()[0]
    if not smoke and sha != recorded:
        sys.exit(f"plan sha256 {sha} does not match the recorded {recorded}; not running")
    t0 = time.time()
    runs, seed0 = [], {}
    for beta in betas:
        for c, (chi, load) in CONDS.items():
            for k in seeds:
                tc = trigger_cell(k)
                for trig in (True, False):
                    f = fls.StochasticThresholdField(chi=chi, load=load, trigger=(TRIG, tc, 2.0) if trig else None,
                                                     beta=beta, seed=k)
                    for _ in range(S_END):
                        f.step()
                    h = f.history
                    rec, fs = analyse(h, k)
                    D, fired = lineage_survival(h["M"], tc)
                    rec.update(cond=c, twin=not trig, beta=beta, seed=k, trigger_cell=tc, D=D, trigger_fired=fired,
                               Q=time_to_quiet(h["M"]))
                    runs.append(rec)
                    if k == seeds[0]:
                        seed0[f"{c}{'' if trig else 'b'}|{beta}"] = dict(h, trigger_cell=tc)
        print(f"beta {beta} done at {time.time() - t0:.0f} s", flush=True)
    rng = random.Random(20261110)
    sel = lambda c, beta, twin=False: [r for r in runs if r["cond"] == c and r["beta"] == beta and r["twin"] == twin]
    ev = dict(plan_sha256=sha, recorded_sha256=recorded, smoke=smoke, seeds=[seeds[0], seeds[-1]], betas=betas,
              nboot=nboot, runner_notes=[
                  "Carried from the first run's runner decisions: undefined bootstrap values count against; rho_fit "
                  "weighted by occupancy, with the stationary-law version beside it; percentile 95% intervals.",
                  "S3: in bootstrap resamples the turn is unwrapped in the direction the full-sample guard found, "
                  "as in the first run's B3; a resample with no turn counts against.",
                  "Balance = fraction read as loop order minus fraction read against; runs read 'none' count in "
                  "neither.",
                  "S2b uses the quadrant lean only (b = 1, eps = 0), as the first run's declared use did; S2a's "
                  "quadrant interval at W = 290 is the same bootstrap draw S2b uses at W = 290.",
                  "S3 reported rows get the same bootstrap interval as S3b wherever a guarded turn counted. S3b "
                  "passes on a guarded turn in either direction, as the plan words it; the direction is reported.",
                  "A resample whose pooled C(1) is exactly 0 is given arg 0 (no direction); it does not occur with 200 runs.",
                  "S1 resamples C1 and C3 independently although they share seeds and placements (conservative), as in "
                  "the first run's A3 and A4.",
                  "Twins carry D and Q at their seed's trigger cell; D is meaningless for them and is not used."], S={}, sanity={})
    for beta in betas:
        S = {}
        rmst = lambda g: sum(r["D"] for r in g) / len(g)
        g1, g2, g3 = sel("C1", beta), sel("C2", beta), sel("C3", beta)
        vals = boot(lambda a, b: rmst(b) - rmst(a), [g1, g3], rng, nboot)
        S["S1"] = dict(RMST={c: rmst(sel(c, beta)) for c in CONDS}, diff=rmst(g3) - rmst(g1), diff_interval=interval(vals),
                       alive_at_300={c: sum(1 for r in sel(c, beta) if r["D"] >= S_END - TRIG) / len(sel(c, beta)) for c in CONDS},
                       trigger_fired={c: sum(1 for r in sel(c, beta) if r["trigger_fired"]) / len(sel(c, beta)) for c in CONDS},
                       Q_mean={c: {"trigger": sum(r["Q"] for r in sel(c, beta)) / len(sel(c, beta)),
                                   "twin": sum(r["Q"] for r in sel(c, beta, True)) / len(sel(c, beta, True))} for c in CONDS},
                       applies=beta == 20.0)
        S["S1"]["pass"] = S["S1"]["diff_interval"][0] > 0
        bal = lambda g, key: (sum(1 for r in g if r["calls"][key] == "loop") - sum(1 for r in g if r["calls"][key] == "against")) / len(g)
        quad_iv = {W: interval(boot(lambda g, k_=f"quad|{W}|1": bal(g, k_), [g2], rng, nboot)) for W in WINDOWS}
        S["S2a"] = {}
        for key in ("quad|290|1", "dom|290|0.0"):
            iv = quad_iv[290] if key == "quad|290|1" else interval(boot(lambda g: bal(g, key), [g2], rng, nboot))
            S["S2a"][key] = dict(balance=bal(g2, key), interval=iv, **{"pass": iv[0] <= 0 <= iv[1]})
        S["S2a_pass_both"] = all(v["pass"] for v in S["S2a"].values())
        minW, table = None, {}
        for W in WINDOWS:
            key = f"quad|{W}|1"
            p3 = sum(1 for r in g3 if r["calls"][key] == "loop") / len(g3)
            iv = quad_iv[W]
            table[W] = dict(C3_loop=p3, C1_loop=sum(1 for r in g1 if r["calls"][key] == "loop") / len(g1),
                            C2_balance=bal(g2, key), C2_interval=iv)
            if minW is None and p3 >= 0.8 and iv[0] <= 0 <= iv[1]:
                minW = W
        S["S2b"] = dict(min_episode_length=minW, by_W=table)
        full = {}
        for c in CONDS:
            g = sel(c, beta)
            for key in g[0]["calls"]:
                full[f"{c}|{key}"] = dict(loop=sum(1 for r in g if r["calls"][key] == "loop") / len(g),
                                          against=sum(1 for r in g if r["calls"][key] == "against") / len(g))
        S["S2_table"] = full
        S["S3"] = {}
        for c in CONDS:
            g = sel(c, beta)
            C1v = pooled_dom(g)[1]
            iv = interval(boot(lambda g_: cmath.phase(pooled_dom(g_)[1]) if pooled_dom(g_)[1] != 0 else 0.0, [g], rng, nboot))
            sign = -1 if iv[1] < 0 else (1 if iv[0] > 0 else 0)
            tr = turn(g, sign) if sign else None
            G2, df, crit = pooled_G2(g)
            entry = dict(argC1_deg=math.degrees(cmath.phase(C1v)) if C1v else None,
                         argC1_interval_deg=[math.degrees(v) for v in iv], direction_shown=sign,
                         guarded_turn=tr, turn_counted=bool(tr and tr.get("tau")), G2=G2, df=df, chi2_999=crit)
            if c == "C2":
                entry["S3a_pass"] = not entry["turn_counted"]
            if entry["turn_counted"]:
                def diff(g_):
                    t_ = turn(g_, sign)
                    return (t_["rho_obs"] - t_["rho_fit"]) if t_ and t_.get("tau") else -math.inf
                dv = boot(diff, [g], rng, nboot)
                entry["diff_interval"] = interval(dv)
                entry["undefined_resamples"] = sum(1 for v in dv if v == -math.inf)
                entry["turn_direction"] = "loop order" if sign < 0 else "against"
            if c == "C3" and beta in (20.0, 10.0):
                entry["S3b_pass"] = bool(entry["turn_counted"] and G2 > crit and entry["diff_interval"][0] > 0)
            S["S3"][c] = entry
        ev["S"][str(beta)] = S
        cells = {}
        for r in sel("C1", beta):
            cells[r["trigger_cell"]] = cells.get(r["trigger_cell"], 0) + 1
        ev["sanity"][str(beta)] = dict(trigger_cells=cells,
                                       twin_M_activity={c: sum(r["totM_sum"] for r in sel(c, beta, True)) for c in CONDS})
    ev["seconds"] = time.time() - t0
    json.dump(ev, open(os.path.join(out, "evaluation.json"), "w"), indent=1, default=str)
    json.dump(runs, open(os.path.join(out, "runs.json"), "w"))
    json.dump(seed0, open(os.path.join(out, "histories-seed0.json"), "w"))
    print(json.dumps({b: {k: v for k, v in ev["S"][b].items() if k != "S2_table"} for b in ev["S"]}, default=str)[:6000])


if __name__ == "__main__":
    main()
