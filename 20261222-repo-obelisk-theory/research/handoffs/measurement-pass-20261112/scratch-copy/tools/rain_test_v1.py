#!/usr/bin/env python3
"""Rain-plot test: the four questions of RAIN-TEST-PLAN.md, and made-up experiments with a known
answer to try them on. Agent-written, 2026-11-12. Standard library only. NO real data is read by this
file as it stands: the reader for the real table is to be written only after the data dictionary has
been seen, and before any outcome is computed (plan, section 6).

An experiment is: dict(site, plot, burned, runs=[run, ...]); a run is dict(kind='dry'|'wet'|'wet2',
mode='rain'|'runon', t=[minutes from the start of water], rain=[applied rate, mm/h, at each reading],
q=[runoff rate, mm/h, at each reading]).

Usage: python3 rain_test.py selfcheck
       python3 rain_test.py madeup [repeats]
"""
import sys, math, random, zlib
from collections import Counter, defaultdict

BASE = 65.0                # the rate every dry run and every wet run starts at, mm/h
PAUSE = 45.0               # minutes between runs
TAIL = 5.0                 # a plateau is the mean of the readings in the last five minutes of a step
STEADY_WINDOW = 10.0       # the dry run counts as settled if runoff changed by less than...
STEADY_CHANGE = 0.05       # ...this share of the applied rate over its last ten minutes
SAME_REST = 0.08           # Q1: plateaus within this share of the applied rate are "the same rest"
TAIL_FLAT = 0.08           # a stepped rate counts as settled if runoff moved less than this share of the rate inside its last five minutes
MEMORY_BAND = 0.10         # Q0: a wet run reaching half its plateau at least this much sooner shows memory
LEAK_BAND = 0.20           # Q2: observed and predicted speed-up within this are "the same forgetting rate"
RISE = 5.0                 # Q3: the rate taken in "rises with the rain rate" if it gains at least this, mm/h
NBOOT = 2000


# ----------------------------------------------------------------------------- reading one run

def steps(run):
    """Split a run into steps of constant applied rate: [(mean rate, first index, last index)].
    A new step starts when the applied rate moves more than 10% from the running mean of the current step."""
    out = []; i0 = None; tot = 0.0
    r = run["rain"]
    for i in range(len(r) + 1):
        x = r[i] if i < len(r) else None
        if i0 is not None and (x is None or x <= 0 or abs(x - tot / (i - i0)) > 0.10 * (tot / (i - i0))):
            out.append((tot / (i - i0), i0, i - 1)); i0 = None
        if x is not None and x > 0:
            if i0 is None:
                i0 = i; tot = 0.0
            tot += x
    return out


def plateau(run, step):
    """Mean runoff over the last five minutes of a step, or None if there are fewer than two readings there."""
    rate, a, b = step
    t_end = run["t"][b]
    v = [run["q"][i] for i in range(a, b + 1) if run["t"][i] >= t_end - TAIL]
    return sum(v) / len(v) if len(v) >= 2 else None


def settled(run, step, strict=True):
    """Did runoff stop changing? strict (the dry run, which lasts 45 minutes whatever happens): the last five
    minutes against the five before. Not strict (a stepped rate, which by protocol was raised only after five
    steady minutes): no drift inside the last five minutes."""
    rate, a, b = step
    t_end = run["t"][b]
    late = [run["q"][i] for i in range(a, b + 1) if run["t"][i] >= t_end - TAIL]
    if strict:
        early = [run["q"][i] for i in range(a, b + 1) if t_end - STEADY_WINDOW <= run["t"][i] < t_end - TAIL]
        if len(late) < 2 or len(early) < 2:
            return None
        return abs(sum(late) / len(late) - sum(early) / len(early)) <= STEADY_CHANGE * rate
    if len(late) < 2 or run["t"][b] - run["t"][a] < TAIL:
        return None
    h = len(late) // 2
    return abs(sum(late[-h:]) / h - sum(late[:h]) / h) <= TAIL_FLAT * rate


def t_half(run, step, level):
    """Minutes from the start of the step until runoff first reaches half of `level` (straight-line between readings)."""
    rate, a, b = step
    if level is None or level <= 0:
        return None
    half = 0.5 * level; t0 = run["t"][a]
    if run["q"][a] >= half:
        return 0.0
    for i in range(a + 1, b + 1):
        if run["q"][i] >= half:
            q0, q1 = run["q"][i - 1], run["q"][i]
            f = (half - q0) / (q1 - q0) if q1 > q0 else 1.0
            return run["t"][i - 1] + f * (run["t"][i] - run["t"][i - 1]) - t0
    return None


def first_base_step(run):
    s = steps(run)
    return s[0] if s and abs(s[0][0] - BASE) <= 7.5 else None


# ----------------------------------------------------------------------------- the four quantities, per experiment

def fit_one(model, pts):
    """Least-squares fit of a one-number curve for the rate taken in against the rain rate. Returns (number, rms error)."""
    def f(c, I):
        if model == "fixed":
            return min(I, c)                               # a fixed capacity: everything up to c is taken in
        if model == "exponential":
            return c * (1.0 - math.exp(-I / c))            # a fixed patchwork of capacities (the published curve)
        return I / (1.0 + I / c)                           # the plain law at rest
    def sse(c):
        return sum((f(c, I) - y) ** 2 for I, y in pts)
    lo, hi = 0.5, 5000.0                                   # golden-section search on a log scale
    a, b = math.log(lo), math.log(hi); g = (math.sqrt(5) - 1) / 2
    c1, c2 = b - g * (b - a), a + g * (b - a)
    for _ in range(80):
        if sse(math.exp(c1)) < sse(math.exp(c2)):
            b, c2 = c2, c1; c1 = b - g * (b - a)
        else:
            a, c1 = c1, c2; c2 = a + g * (b - a)
    c = math.exp((a + b) / 2)
    return c, math.sqrt(sse(c) / len(pts))


def measure(ex):
    """Everything the plan needs from one experiment. Any part that cannot be computed is None."""
    out = dict(site=ex["site"], plot=ex["plot"], burned=ex.get("burned", False))
    dry = next((r for r in ex["runs"] if r["kind"] == "dry"), None)
    wet = next((r for r in ex["runs"] if r["kind"] == "wet" and r.get("mode", "rain") == "rain"), None)
    if dry is None or wet is None:
        return out
    sd = first_base_step(dry); sw = first_base_step(wet)
    if sd is None or sw is None:
        return out
    pd, pw = plateau(dry, sd), plateau(wet, sw)
    out["dry_settled"] = settled(dry, sd)
    out["wet_settled"] = settled(wet, sw, strict=False)
    out["share_dry"] = pd / sd[0] if pd is not None else None
    out["share_wet"] = pw / sw[0] if pw is not None else None
    if pd is None or pw is None:
        return out
    # Q1: the same rest from a dry start and from a wet start (only where the dry run had settled)
    if out["dry_settled"] and out["wet_settled"]:
        out["rest_gap"] = pw / sw[0] - pd / sd[0]
    # Q0 and Q2: how much sooner the wet run gets half-way, against what the dry run's own rise implies
    td, tw = t_half(dry, sd, pd), t_half(wet, sw, pw)
    if td and td > 0 and tw is not None and out["dry_settled"] and pd > 0.05 * sd[0]:
        out["speed_ratio"] = tw / td
        k = math.log(2) / td                               # per minute: the dry run's rise read as the plain law's settling rate
        rho = min(0.999, pd / sd[0])
        lam = k * (1.0 - rho)                              # the forgetting rate that settling rate and plateau imply
        x = (1.0 - math.exp(-k * (dry["t"][sd[2]] - dry["t"][sd[1]]))) * math.exp(-lam * PAUSE)
        out["speed_ratio_predicted"] = max(0.0, 1.0 + math.log2(1.0 - x)) if x < 1 else 0.0
        out["leak_gap"] = out["speed_ratio"] - out["speed_ratio_predicted"]
    # exploratory: does the dry run send back MORE early on than at its plateau (the mark of ground that takes in more once wetted)?
    early = [dry["q"][i] / sd[0] for i in range(sd[1], sd[2] + 1) if dry["t"][i] - dry["t"][sd[1]] <= 15.0]
    if early:
        out["overshoot"] = max(early) - pd / sd[0]
    # Q3: the rate taken in at rest against the rain rate, over the steps of the wet run
    pts = []
    for s in steps(wet):
        p = plateau(wet, s)
        if p is not None and settled(wet, s, strict=False):    # only steps where runoff had stopped changing
            pts.append((s[0], s[0] - p))
    if len(pts) >= 3 and pts[-1][0] - pts[-1][1] > 0.05 * pts[-1][0]:      # at least three rates, and runoff at the top one
        out["n_rates"] = len(pts)
        out["rise"] = pts[-1][1] - pts[0][1]
        for m in ("fixed", "exponential", "hyperbola"):
            out["number_" + m], out["rms_" + m] = fit_one(m, pts)
    return out


# ----------------------------------------------------------------------------- summaries and verdicts

def boot(rows, key, fn, rng):
    """Median of fn over experiments, with a 90% range from resampling whole sites."""
    by = defaultdict(list)
    for r in rows:
        v = fn(r)
        if v is not None:
            by[r["site"]].append(v)
    vals = [v for vs in by.values() for v in vs]
    if len(vals) < 8 or len(by) < 4:
        return None
    med = lambda v: sorted(v)[len(v) // 2]
    sites = sorted(by)
    bs = []
    for _ in range(NBOOT):
        v = [x for s in (rng.choice(sites) for _ in sites) for x in by[s]]
        bs.append(med(v))
    bs.sort()
    return dict(n=len(vals), sites=len(by), median=med(vals), lo=bs[int(0.05 * NBOOT)], hi=bs[int(0.95 * NBOOT) - 1])


def verdicts(rows, rng):
    g = lambda k: (lambda r: r.get(k))
    R = {}
    R["Q0"] = boot(rows, "speed_ratio", g("speed_ratio"), rng)
    R["Q1"] = boot(rows, "rest_gap", g("rest_gap"), rng)
    R["Q2"] = boot(rows, "leak_gap", g("leak_gap"), rng)
    R["Q3_rise"] = boot(rows, "rise", g("rise"), rng)
    d = lambda a, b: (lambda r: (r["rms_" + a] - r["rms_" + b]) if "rms_" + a in r else None)
    R["Q3_hyp_vs_fixed"] = boot(rows, "", d("hyperbola", "fixed"), rng)
    R["Q3_hyp_vs_exp"] = boot(rows, "", d("hyperbola", "exponential"), rng)
    R["Q3_exp_vs_fixed"] = boot(rows, "", d("exponential", "fixed"), rng)
    V = {}
    s = R["Q0"]
    V["Q0 does the plot remember the first dose?"] = ("cannot say" if not s else
        "yes" if s["hi"] < 1.0 and s["median"] <= 1.0 - MEMORY_BAND else
        "no memory seen" if s["lo"] >= 1.0 - MEMORY_BAND and s["hi"] <= 1.0 + MEMORY_BAND else "undecided")
    s = R["Q1"]
    V["Q1 the same rest from a dry and a wet start?"] = ("cannot say" if not s else
        "same rest" if s["lo"] >= -SAME_REST and s["hi"] <= SAME_REST else
        "wet start sends back more" if s["lo"] > 0 and s["median"] >= SAME_REST else
        "wet start sends back less" if s["hi"] < 0 and s["median"] <= -SAME_REST else "undecided")
    s = R["Q2"]
    V["Q2 does memory across the pause match the leak the rise implies?"] = ("cannot say" if not s else
        "matches" if s["lo"] >= -LEAK_BAND and s["hi"] <= LEAK_BAND else
        "memory outlasts it" if s["hi"] < 0 and s["median"] <= -LEAK_BAND else
        "forgets faster" if s["lo"] > 0 and s["median"] >= LEAK_BAND else "undecided")
    a, b, c, rise = R["Q3_hyp_vs_fixed"], R["Q3_hyp_vs_exp"], R["Q3_exp_vs_fixed"], R["Q3_rise"]
    rises = bool(rise and rise["lo"] > 0 and rise["median"] >= RISE)
    if not (a and b and c):
        v = "cannot say"
    elif not rises and not (a["lo"] > 0 and c["lo"] > 0):
        v = "no clear rise with the rain rate, so the curves are not compared"
    elif a["hi"] < 0 and b["hi"] < 0:
        v = "the plain law's curve fits best"
    elif b["lo"] > 0 and c["hi"] < 0:
        v = "the published patchwork curve fits best"
    elif a["lo"] > 0 and c["lo"] > 0:
        v = "a fixed capacity fits best"
    elif a["hi"] < 0 and c["hi"] < 0:
        v = "a levelling curve beats a fixed capacity; the two curves are not separated"
    else:
        v = "undecided"
    V["Q3 the rate taken in at rest, against the rain rate"] = v
    V["Q3 (model-free) does the rate taken in rise with the rain rate?"] = ("cannot say" if not rise else
        "rises" if rise["lo"] > 0 and rise["median"] >= RISE else
        "does not rise" if rise["hi"] < RISE and abs(rise["median"]) < RISE else "undecided")
    over = Counter()
    for r in rows:
        if "overshoot" in r:
            over[("burned" if r["burned"] else "unburned", "early share exceeds the plateau by more than 0.10" if r["overshoot"] > 0.10 else "does not")] += 1
    R["exploratory_overshoot"] = {f"{a}: {b}": n for (a, b), n in sorted(over.items())}
    return R, V


def describe(rows):
    """Counts only: how many experiments supply each quantity. Safe to print before any verdict."""
    c = Counter()
    for r in rows:
        c["experiments"] += 1
        c["with a dry run and a rain wet run starting at the base rate"] += "share_dry" in r
        c["dry run settled"] += bool(r.get("dry_settled"))
        for k in ("rest_gap", "speed_ratio", "leak_gap", "rms_hyperbola"):
            c["usable for " + k] += k in r
    return dict(c)


# ----------------------------------------------------------------------------- made-up experiments

WORLDS = ("plain", "physics", "patchwork", "two_stores")


def gen_experiment(world, seed, eid, site):
    """One made-up experiment under a chosen law. All rates in mm/h, time in minutes.
    plain      : one store that fills with what is taken in and leaks; share sent back = store level.
    physics    : textbook soil: a capacity that falls as water accumulates in the ground, no leak in 45 minutes.
    patchwork  : no store at all; a fixed spread of capacities across the plot; puddles fill first and drain in the pause.
    two_stores : the plain law's fast store, on top of a slow store that hardens the plot and barely leaks."""
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{eid}".encode()))
    m = math.exp(rng.gauss(math.log(70.0), 0.5))
    k65 = rng.uniform(0.10, 0.30)
    lam = k65 / (1.0 + BASE / m); kap = lam / m
    Ks = math.exp(rng.gauss(math.log(25.0), 0.5)); G = rng.uniform(5.0, 20.0)
    mu = math.exp(rng.gauss(math.log(60.0), 0.5)); puddle_cap = rng.uniform(1.0, 3.0)
    slow_gain = rng.uniform(0.02, 0.06)
    state = dict(rho=0.0, F=0.5, puddle=0.0, slow=0.0, route=0.0)
    dt = 0.05

    def advance(I, minutes, record=None, t0=0.0, hold_until_steady=False):
        next_read = t0 + rng.uniform(0.5, 1.5)
        n = int(round(minutes / dt)); trail = []
        for j in range(int(round(60.0 / dt)) if hold_until_steady else n):
            t = t0 + (j + 1) * dt
            if hold_until_steady:                           # the operator raises the rate once runoff has been steady five minutes
                trail.append(state["route"])
                back = int(round(5.0 / dt))
                if j * dt >= 8.0 and len(trail) > back and abs(trail[-1] - trail[-1 - back]) < 0.02 * I + 0.5:
                    return t - dt
            Ih = I / 60.0                                   # mm per minute
            if world in ("plain", "two_stores"):
                m_eff = m / (1.0 + slow_gain * state["slow"]) if world == "two_stores" else m
                kap_e = lam / m_eff
                run = I * state["rho"]
                state["rho"] += dt * (kap_e * I * (1.0 - state["rho"]) - lam * state["rho"])
                state["rho"] = min(1.0, max(0.0, state["rho"]))
                state["slow"] += dt * ((I - run) / 60.0 - state["slow"] / 1440.0)
            elif world == "physics":
                cap = Ks * (1.0 + G / max(state["F"], 0.05))
                supply = I + (state["puddle"] / dt) * 60.0 if I == 0 else I
                inf = min(supply, cap)
                state["F"] += dt * inf / 60.0
                excess = max(0.0, I - inf)
                if I == 0:
                    state["puddle"] = max(0.0, state["puddle"] - dt * inf / 60.0); run = 0.0
                else:
                    fill = min(excess * dt / 60.0, puddle_cap - state["puddle"])
                    state["puddle"] += fill; run = excess - fill * 60.0 / dt
            else:                                           # patchwork
                excess = I - mu * (1.0 - math.exp(-I / mu)) if I > 0 else 0.0
                if I == 0:
                    state["puddle"] = max(0.0, state["puddle"] - dt * puddle_cap / 20.0); run = 0.0
                else:
                    fill = min(excess * dt / 60.0, puddle_cap - state["puddle"])
                    state["puddle"] += fill; run = excess - fill * 60.0 / dt
            state["route"] += dt * (run - state["route"]) / 1.5        # the flume lags the plot by about a minute and a half
            if record is not None and t >= next_read:
                record["t"].append(t); record["rain"].append(I * (1.0 + rng.gauss(0, 0.02)) if I > 0 else 0.0)
                record["q"].append(max(0.0, state["route"] + rng.gauss(0, 2.0)))
                next_read = t + rng.uniform(0.7, 2.5)
        return t0 + (60.0 if hold_until_steady else minutes)

    runs = []
    dry = dict(kind="dry", mode="rain", t=[], rain=[], q=[])
    advance(BASE, 45.0, dry); runs.append(dry)
    advance(0.0, PAUSE)
    wet = dict(kind="wet", mode="rain", t=[], rain=[], q=[]); t = 0.0
    for I in (65.0, 100.0, 125.0, 150.0, 180.0):
        t = advance(I, 0.0, wet, t, hold_until_steady=True)
    runs.append(wet)
    return dict(site=site, plot=eid, burned=False, runs=runs)


def madeup(repeats=12, n_exp=272, n_sites=23):
    for world in WORLDS:
        tally = defaultdict(Counter)
        first = None
        for rep in range(repeats):
            rows = [measure(gen_experiment(world, rep, e, e % n_sites)) for e in range(n_exp)]
            R, V = verdicts(rows, random.Random(rep))
            for q, v in V.items():
                tally[q][v] += 1
            if rep == 0:
                first = (describe(rows), R)
        print(f"\n=== made-up world: {world}  ({repeats} repeats of {n_exp} experiments at {n_sites} sites)")
        print("   first repeat, counts:", first[0])
        for k, s in first[1].items():
            if s and "median" in s:
                print(f"   first repeat, {k}: median {s['median']:.3f}  [{s['lo']:.3f}, {s['hi']:.3f}]  from {s['n']} experiments")
        for q in tally:
            print(f"   {q}: " + "; ".join(f"{v} x{n}" for v, n in tally[q].most_common()))
        sys.stdout.flush()


def selfcheck():
    ok = True
    def check(name, cond):
        nonlocal ok
        print(("  ok   " if cond else "  FAIL ") + name); ok = ok and cond
    run = dict(kind="wet", mode="rain", t=[float(i) for i in range(1, 31)], rain=[65.0] * 15 + [100.0] * 15,
               q=[min(30.0, 3.0 * i) for i in range(1, 16)] + [60.0] * 15)
    s = steps(run)
    check("a run is split into its two steps", len(s) == 2 and abs(s[0][0] - 65) < 1e-9 and abs(s[1][0] - 100) < 1e-9)
    check("the plateau is the mean of the last five minutes", abs(plateau(run, s[0]) - 30.0) < 1e-9 and abs(plateau(run, s[1]) - 60.0) < 1e-9)
    check("time to half the plateau is read between readings", abs(t_half(run, s[0], 30.0) - 4.0) < 1e-9)
    check("a step still rising is not counted as settled, and a flat one is", settled(run, s[0]) is False and settled(run, s[1]) is True
          and settled(run, s[1], strict=False) is True)
    for model, f in (("fixed", lambda I: min(I, 40.0)), ("exponential", lambda I: 60.0 * (1 - math.exp(-I / 60.0))), ("hyperbola", lambda I: I / (1 + I / 90.0))):
        pts = [(I, f(I)) for I in (65.0, 100.0, 125.0, 150.0, 180.0)]
        fits = {m: fit_one(m, pts) for m in ("fixed", "exponential", "hyperbola")}
        check(f"points made from the {model} curve are fitted best by it, with its own number recovered",
              min(fits, key=lambda m: fits[m][1]) == model and fits[model][1] < 0.01
              and abs(fits[model][0] - {"fixed": 40.0, "exponential": 60.0, "hyperbola": 90.0}[model]) < 0.5)
    print("SELF-CHECK", "passed" if ok else "FAILED")
    return ok


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] == "selfcheck":
        sys.exit(0 if selfcheck() else 1)
    elif sys.argv[1] == "madeup":
        madeup(int(sys.argv[2]) if len(sys.argv) > 2 else 12)
