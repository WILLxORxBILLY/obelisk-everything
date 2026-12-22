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
PAUSE = 45.0               # the protocol's pause between runs, minutes
PAUSE_IF_UNRECORDED = 25.0 # where the table does not record the real gap, test B assumes a short one: the assumption least
                           # favourable to finding "memory outlasts it" (a short pause lets a single leak keep more)
SETTLE_TIMES = 6.0         # test B uses only dry runs that lasted at least six times their own time to half
MIN_TOP_RATE = 140.0       # test C uses only wet runs whose highest settled rate is at least this, mm/h
TAIL = 5.0                 # a plateau is the mean of the readings in the last five minutes of a step
STEADY_WINDOW = 10.0       # the dry run counts as settled if runoff changed by less than...
STEADY_CHANGE = 0.05       # ...this share of the applied rate over its last ten minutes
TAIL_FLAT = 0.08           # a stepped rate counts as settled if runoff moved less than this share of the rate inside its last five minutes
SHARE_FLOOR, SHARE_CEIL = 0.05, 0.95   # plots that send back almost nothing or almost everything at the base rate tell us nothing
ONSET = 0.05               # runoff has "begun" when it passes this share of the plateau
LEAK_BAND = 0.20           # QB: observed and predicted speed-up within this are "one forgetting rate"
MIN_PREDICTED_RISE = 15.0  # QC: use plots where the plain law itself predicts the rate taken in to rise at least this much, mm/h
RISE_CUT = 0.35            # QC: observed rise as a share of the plain law's predicted rise; a fixed capacity gives 0, the law gives 1
RATE_DOUBT = 0.05          # QC: the verdict must hold if the recorded top rate is 5% too high or too low
# The four values below are the plan's (version 3). Addendum A, written after the table's STRUCTURE was seen and before
# any outcome, changes them through set_rules("adapted"); set_rules("frozen") runs the plan exactly as first written.
DRY_TAIL = 5.0             # the dry run's plateau window, minutes
DRY_BEFORE = 5.0           # ...compared with the window of this length before it
BASE_LO, BASE_HI = 57.5, 72.5   # a run must start at a rate in this range, mm/h
TOP_IS_HIGHEST = False     # test C's top step: the last settled step (plan) or the settled step with the highest rate (addendum)
NBOOT = 2000
SEED = 20261112            # for the resampling; fixed in advance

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


def plateau(run, step, tail=None):
    """Mean runoff over the last minutes of a step (five, or `tail`), or None if there are fewer than two readings there."""
    rate, a, b = step
    t_end = run["t"][b]
    tail = TAIL if tail is None else tail
    v = [run["q"][i] for i in range(a, b + 1) if run["t"][i] >= t_end - tail]
    return sum(v) / len(v) if len(v) >= 2 else None


def settled(run, step, strict=True):
    """Did runoff stop changing? strict (the dry run, which lasts 45 minutes whatever happens): the last five
    minutes against the five before. Not strict (a stepped rate, which by protocol was raised only after five
    steady minutes): no drift inside the last five minutes."""
    rate, a, b = step
    t_end = run["t"][b]
    late = [run["q"][i] for i in range(a, b + 1) if run["t"][i] >= t_end - TAIL]
    if strict:
        late = [run["q"][i] for i in range(a, b + 1) if run["t"][i] >= t_end - DRY_TAIL]
        early = [run["q"][i] for i in range(a, b + 1) if t_end - DRY_TAIL - DRY_BEFORE <= run["t"][i] < t_end - DRY_TAIL]
        if len(late) < 2 or len(early) < 2:
            return None
        return abs(sum(late) / len(late) - sum(early) / len(early)) <= STEADY_CHANGE * rate
    if len(late) < 2 or run["t"][b] - run["t"][a] < TAIL:
        return None
    h = len(late) // 2
    return abs(sum(late[-h:]) / h - sum(late[:h]) / h) <= TAIL_FLAT * rate


def crossing(run, step, level):
    """Minutes from the start of water (time zero of the run) until runoff first reaches `level`, reading in a
    straight line between readings. Runoff is zero at time zero, or, where the table records the time at which
    runoff began, zero until then. None if it never gets there in this step."""
    rate, a, b = step
    if level is None or level <= 0:
        return None
    t0, q0 = (run.get("t_runoff") or 0.0), 0.0
    for i in range(a, b + 1):
        t1, q1 = run["t"][i], run["q"][i]
        if q1 >= level:
            if t1 <= t0:
                return t1
            f = (level - q0) / (q1 - q0) if q1 > q0 else 1.0
            return t0 + f * (t1 - t0)
        if t1 > t0:
            t0, q0 = t1, q1
    return None


def first_base_step(run):
    s = steps(run)
    return s[0] if s and BASE_LO <= s[0][0] <= BASE_HI else None


def set_rules(name):
    """'frozen': the plan, version 3, as written. 'adapted': Addendum A (10-minute windows for the sparsely read dry
    run; base rates of 50 to 80 mm/h with the wet run's first rate within 10% of the dry run's; the highest settled step)."""
    g = globals()
    if name == "frozen":
        g.update(DRY_TAIL=5.0, DRY_BEFORE=5.0, BASE_LO=57.5, BASE_HI=72.5, TOP_IS_HIGHEST=False)
    elif name == "adapted":
        g.update(DRY_TAIL=10.0, DRY_BEFORE=10.0, BASE_LO=50.0, BASE_HI=80.0, TOP_IS_HIGHEST=True)
    else:
        raise ValueError(name)


# ----------------------------------------------------------------------------- the quantities, per experiment

def clean(run):
    """Reader rules, fixed in advance: readings in time order; a reading with a missing or non-numeric time, rate or
    runoff is left out; a zero rate with rain on both sides of it is a recording gap and is left out too."""
    def good(v):
        return isinstance(v, (int, float)) and not isinstance(v, bool) and v == v and abs(v) != float("inf")
    rows = sorted((t, r, q) for t, r, q in zip(run["t"], run["rain"], run["q"]) if good(t) and good(r) and good(q))
    wet = [i for i, x in enumerate(rows) if x[1] > 0]
    if wet:
        rows = [x for i, x in enumerate(rows) if x[1] > 0 or i < wet[0] or i > wet[-1]]
    return dict(run, t=[x[0] for x in rows], rain=[x[1] for x in rows], q=[x[2] for x in rows])


def speedup_predicted(t_half_dry, share, dry_minutes, pause):
    """The plain law, with nothing free: from how fast the dry run rose and where it settled, how much sooner
    (as a ratio of times to half) should the wet run get half-way after the pause?"""
    k = math.log(2) / t_half_dry                           # settling rate per minute at the base rate
    lam = k * (1.0 - share)                                # the leak that rate and plateau imply
    x = (1.0 - math.exp(-k * dry_minutes)) * math.exp(-lam * pause)    # store at the start of the wet run, over its rest level
    return max(0.0, 1.0 + math.log2(1.0 - x)) if x < 0.5 else 0.0


def measure(ex):
    """Everything the plan needs from one experiment. Any part that cannot be computed is left out, and why is counted."""
    out = dict(site=ex["site"], plot=ex["plot"], burned=ex.get("burned", False), why=[])
    drys = [r for r in ex["runs"] if r["kind"] == "dry"]
    wets = [r for r in ex["runs"] if r["kind"] == "wet" and r.get("mode", "rain") == "rain"]
    if len(drys) != 1 or len(wets) != 1:
        out["why"].append("not exactly one dry run and one rained-on wet run"); return out
    dry, wet = clean(drys[0]), clean(wets[0])
    sd, sw = first_base_step(dry), first_base_step(wet)
    if sd is None or sw is None:
        out["why"].append("a run does not start at the base rate"); return out
    if abs(sw[0] - sd[0]) > 0.10 * sd[0]:
        out["why"].append("wet run's first rate more than 10% from the dry run's"); return out
    pd = plateau(dry, sd, DRY_TAIL)
    if pd is None or not settled(dry, sd):
        out["why"].append("dry run not settled"); return out
    share = pd / sd[0]
    out["share_dry"] = share
    early = [dry["q"][i] / sd[0] for i in range(sd[1], sd[2] + 1) if dry["t"][i] <= 15.0]
    if early:
        out["overshoot"] = max(early) - share                  # described only
    if not (SHARE_FLOOR <= share <= SHARE_CEIL):
        out["why"].append("share at the base rate outside 5% to 95%"); return out
    pw = plateau(wet, sw)
    if pw is not None and settled(wet, sw, strict=False):
        out["plateau_gap"] = pw / sw[0] - share                # described only; the wet step is ended by the operator
    # QA and QB. The wet run's half-way mark is half the DRY plateau: the law says there is one rest, and the wet
    # step is ended by the operator before it has fully settled.
    level = 0.5 * pd * (sw[0] / sd[0])
    td, tw = crossing(dry, sd, 0.5 * pd), crossing(wet, sw, level)
    od, ow = crossing(dry, sd, ONSET * pd), crossing(wet, sw, ONSET * pd * (sw[0] / sd[0]))
    pause = ex.get("pause")
    if not (isinstance(pause, (int, float)) and pause > 0):
        pause = PAUSE_IF_UNRECORDED; out["pause_assumed"] = True
    dry_minutes = dry["t"][sd[2]]
    if td is None or td <= 0:
        out["why"].append("dry run's time to half not readable")
    elif td * SETTLE_TIMES > dry_minutes:
        out["why"].append("dry run too slow to have settled (under six times its time to half)")
    elif tw is None:
        out["wet_never_half"] = True                           # counted and reported; the mark of ground that takes in more once wetted
    else:
        out["speed_ratio"] = tw / td
        out["leak_gap"] = tw / td - speedup_predicted(td, share, dry_minutes, pause)
        if od is not None and ow is not None and td - od > 0.25:   # the same, counting from when runoff began (puddles forgiven)
            out["speed_ratio_after_onset"] = max(0.0, tw - ow) / (td - od)
            out["leak_gap_after_onset"] = out["speed_ratio_after_onset"] - speedup_predicted(td - od, share, dry_minutes - od, pause)
    # QC. The plain law's own prediction for the top rate, from the dry run's plateau alone.
    kept_base = sd[0] - pd
    tops = [(s, plateau(wet, s)) for s in steps(wet)[1:]]
    tops = [(s, p) for s, p in tops if p is not None and settled(wet, s, strict=False)]
    if TOP_IS_HIGHEST and tops:
        tops = sorted(tops, key=lambda x: x[0][0])
    if tops and kept_base > 0 and tops[-1][0][0] >= MIN_TOP_RATE:
        s, p = tops[-1]
        m = sd[0] * kept_base / (sd[0] - kept_base)            # the law's one number for this plot
        out["predicted_rise"] = s[0] / (1.0 + s[0] / m) - kept_base
        out["rise"] = (s[0] - p) - kept_base; out["top_rate"] = s[0]
        if out["predicted_rise"] >= MIN_PREDICTED_RISE:        # the same plots for all three versions
            for tag, f in (("", 1.0), ("_low", 1.0 - RATE_DOUBT), ("_high", 1.0 + RATE_DOUBT)):
                I = s[0] * f
                out["rise_index" + tag] = ((I - p) - kept_base) / (I / (1.0 + I / m) - kept_base)
    elif tops and kept_base > 0:
        out["why"].append("highest settled rate below 140 mm/h")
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
    R = {k: boot(rows, k, g(k), rng) for k in ("speed_ratio", "leak_gap", "speed_ratio_after_onset", "leak_gap_after_onset",
                                                "rise_index", "rise_index_low", "rise_index_high", "rise", "plateau_gap")}
    V = {}
    s = R["speed_ratio"]
    V["QA is the second run quicker to get half-way? (described, not a test)"] = ("cannot say" if not s else
        "quicker" if s["hi"] < 1.0 else "slower" if s["lo"] > 1.0 else "about the same")
    def leak(s):
        return ("cannot say" if not s else
                "matches" if s["lo"] >= -LEAK_BAND and s["hi"] <= LEAK_BAND else
                "memory outlasts it" if s["hi"] < 0 and s["median"] <= -LEAK_BAND else
                "forgets faster" if s["lo"] > 0 and s["median"] >= LEAK_BAND else "undecided")
    V["QB one forgetting rate? (the law as written, timed from the start of rain)"] = leak(R["leak_gap"])
    V["QB the same, timed from when runoff began (puddles forgiven)"] = leak(R["leak_gap_after_onset"])
    def rise(s):
        return None if not s else "rises" if s["lo"] > RISE_CUT else "does not rise" if s["hi"] < RISE_CUT else "undecided"
    three = [rise(R[k]) for k in ("rise_index", "rise_index_low", "rise_index_high")]
    V["QC does the rate taken in rise with the rain rate as the law's curve needs?"] = (
        "cannot say" if None in three else
        "rises (a levelling curve, not a fixed capacity)" if all(x == "rises" for x in three) else
        "does not rise (a fixed capacity, or hardening during the run)" if all(x == "does not rise" for x in three) else "undecided")
    over = Counter(); never = Counter()
    for r in rows:
        b = "burned" if r["burned"] else "unburned"
        if "overshoot" in r:
            over[(b, "early share exceeds the plateau by more than 0.10" if r["overshoot"] > 0.10 else "does not")] += 1
        if r.get("wet_never_half"):
            never[b] += 1
    R["described_overshoot"] = {f"{a}: {b}": n for (a, b), n in sorted(over.items())}
    R["described_wet_run_never_half_way"] = dict(never)
    return R, V


def describe(rows):
    """Counts only: how many experiments supply each quantity, and why the others do not. Safe to print before any verdict."""
    c = Counter()
    for r in rows:
        c["experiments"] += 1
        for k in ("share_dry", "speed_ratio", "leak_gap_after_onset", "rise_index", "plateau_gap"):
            c["usable for " + k] += k in r
        for w in r.get("why", []):
            c["left out: " + w] += 1
    return dict(c)


# ----------------------------------------------------------------------------- made-up experiments

WORLDS = ("plain", "physics", "patchwork", "two_stores")
DEFAULTS = dict(like_table=False, pause=45.0, pause_recorded=False, m_median=70.0, k_lo=0.10, k_hi=0.30, noise=2.0, lag=1.5, read_lo=0.7, read_hi=2.5, hold_min=8.0,
                steady_tol=0.02, rate_err=0.0, puddle_drains=True, Ks_median=25.0, mu_median=60.0)


def gen_experiment(world, seed, eid, site, cfg=None):
    """One made-up experiment under a chosen law. All rates in mm/h, time in minutes.
    plain      : one store that fills with what is taken in and leaks; share sent back = store level.
    physics    : textbook soil: a capacity that falls as water accumulates in the ground, no leak in 45 minutes.
    patchwork  : no store at all; a fixed spread of capacities across the plot; puddles fill first and drain in the pause.
    two_stores : the plain law's fast store, on top of a slow store that hardens the plot and barely leaks.
    cfg overrides DEFAULTS: how porous the plots are, how fast they settle, reading noise, flume lag, how often runoff
    is read, how the operator ends a step, an error in the recorded rates above the base rate, puddles that do not drain."""
    c = dict(DEFAULTS); c.update(cfg or {})
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{eid}".encode()))
    m = math.exp(rng.gauss(math.log(c["m_median"]), 0.5))
    k65 = rng.uniform(c["k_lo"], c["k_hi"])
    lam = k65 / (1.0 + BASE / m)
    Ks = math.exp(rng.gauss(math.log(c["Ks_median"]), 0.5)); G = rng.uniform(5.0, 20.0)
    mu = math.exp(rng.gauss(math.log(c["mu_median"]), 0.5)); puddle_cap = rng.uniform(1.0, 3.0)
    slow_gain = rng.uniform(0.02, 0.06)
    state = dict(rho=0.0, F=0.5, puddle=0.0, slow=0.0, route=0.0)
    dt = 0.05
    base = rng.choice([60.0, 61.0, 62.0, 64.0, 65.0, 74.0]) if c["like_table"] else BASE      # the table's dry runs start at 57 to 76
    dry_minutes = rng.choice([25.0, 35.0, 40.0, 40.0, 40.0, 45.0]) if c["like_table"] else 45.0
    sparse = [False]                                         # the table's dry runs are read every 1 to 3 minutes early, 3 to 6 later

    def advance(I, minutes, record=None, t0=0.0, hold_until_steady=False):
        next_read = t0 + rng.uniform(0.5, 1.5)
        n = int(round(minutes / dt)); trail = []
        shown = I * (1.0 + c["rate_err"]) if I > 90.0 else I              # what the table would record
        for j in range(int(round(60.0 / dt)) if hold_until_steady else n):
            t = t0 + (j + 1) * dt
            if hold_until_steady:                           # the operator raises the rate once runoff has looked steady five minutes
                trail.append(state["route"])
                back = int(round(5.0 / dt))
                if j * dt >= c["hold_min"] and len(trail) > back and abs(trail[-1] - trail[-1 - back]) < c["steady_tol"] * I + 0.5:
                    return t - dt
            if world in ("plain", "two_stores"):
                m_eff = m / (1.0 + slow_gain * state["slow"]) if world == "two_stores" else m
                kap_e = lam / m_eff
                run = I * state["rho"]
                state["rho"] += dt * (kap_e * I * (1.0 - state["rho"]) - lam * state["rho"])
                state["rho"] = min(1.0, max(0.0, state["rho"]))
                state["slow"] += dt * ((I - run) / 60.0 - state["slow"] / 1440.0)
            elif world == "physics":
                cap = Ks * (1.0 + G / max(state["F"], 0.05))
                if I == 0:
                    if c["puddle_drains"]:
                        d = min(state["puddle"], dt * cap / 60.0); state["puddle"] -= d; state["F"] += d
                    run = 0.0
                else:
                    inf = min(I, cap); state["F"] += dt * inf / 60.0
                    excess = I - inf
                    fill = min(excess * dt / 60.0, puddle_cap - state["puddle"])
                    state["puddle"] += fill; run = excess - fill * 60.0 / dt
            else:                                           # patchwork
                excess = I - mu * (1.0 - math.exp(-I / mu)) if I > 0 else 0.0
                if I == 0:
                    if c["puddle_drains"]:
                        state["puddle"] = max(0.0, state["puddle"] - dt * puddle_cap / 20.0)
                    run = 0.0
                else:
                    fill = min(excess * dt / 60.0, puddle_cap - state["puddle"])
                    state["puddle"] += fill; run = excess - fill * 60.0 / dt
            state["route"] += dt * (run - state["route"]) / max(c["lag"], dt)   # the flume lags the plot
            if record is not None and t >= next_read:
                record["t"].append(t); record["rain"].append(shown * (1.0 + rng.gauss(0, 0.02)) if I > 0 else 0.0)
                record["q"].append(max(0.0, state["route"] + rng.gauss(0, c["noise"])))
                if sparse[0]:
                    next_read = t + (rng.uniform(1.0, 3.0) if t < 15.0 else rng.uniform(3.0, 6.0))
                else:
                    next_read = t + rng.uniform(c["read_lo"], c["read_hi"])
        return t0 + (60.0 if hold_until_steady else minutes)

    runs = []
    dry = dict(kind="dry", mode="rain", t=[], rain=[], q=[])
    sparse[0] = c["like_table"]
    advance(base, dry_minutes, dry); runs.append(dry)
    sparse[0] = False
    advance(0.0, c["pause"])
    state["route"] = 0.0
    wet = dict(kind="wet", mode="rain", t=[], rain=[], q=[]); t = 0.0
    for I in (base, 100.0, 125.0, 150.0, 180.0):
        t = advance(I, 0.0, wet, t, hold_until_steady=True)
    runs.append(wet)
    ex = dict(site=site, plot=eid, burned=False, runs=runs)
    if c["pause_recorded"]:
        ex["pause"] = c["pause"]
    return ex


VARIANTS = [("as first imagined", {}),
            ("porous plots (little sent back)", dict(m_median=300.0, Ks_median=55.0, mu_median=200.0)),
            ("tight plots (most sent back)", dict(m_median=18.0, Ks_median=8.0, mu_median=18.0)),
            ("slow settling", dict(k_lo=0.03, k_hi=0.10)),
            ("noise three times larger", dict(noise=6.0)),
            ("runoff read every 3 to 5 minutes", dict(read_lo=3.0, read_hi=5.0)),
            ("flume lags four minutes", dict(lag=4.0)),
            ("operator raises the rate early", dict(hold_min=5.0, steady_tol=0.06)),
            ("recorded rates 10% too high", dict(rate_err=0.10)),
            ("recorded rates 10% too low", dict(rate_err=-0.10)),
            ("puddles do not drain in the pause", dict(puddle_drains=False)),
            ("very slow settling (12 to 35 minutes to half)", dict(k_lo=0.02, k_hi=0.06)),
            ("true pause 25 minutes, not recorded, slow plots", dict(pause=25.0, k_lo=0.03, k_hi=0.10)),
            ("true pause 35 minutes, not recorded, slow plots", dict(pause=35.0, k_lo=0.03, k_hi=0.10)),
            ("true pause 70 minutes, not recorded", dict(pause=70.0)),
            ("pause recorded (45 minutes)", dict(pause_recorded=True))]


LIKE_TABLE = [("like the table: sparse dry-run readings, base rates 60 to 74, dry runs 25 to 45 minutes", dict(like_table=True)),
              ("like the table, noise three times larger", dict(like_table=True, noise=6.0)),
              ("like the table, slow settling", dict(like_table=True, k_lo=0.03, k_hi=0.10)),
              ("like the table, flume lags four minutes", dict(like_table=True, lag=4.0)),
              ("like the table, recorded rates 5% too high", dict(like_table=True, rate_err=0.05)),
              ("like the table, recorded rates 5% too low", dict(like_table=True, rate_err=-0.05)),
              ("like the table, porous plots", dict(like_table=True, m_median=300.0, Ks_median=55.0, mu_median=200.0))]


def madeup(repeats=6, n_exp=272, n_sites=23, variants=None):
    for name, cfg in (variants or VARIANTS):
        print(f"\n##### made-up conditions: {name}")
        for world in WORLDS:
            tally = defaultdict(Counter); first = None
            for rep in range(repeats):
                rows = [measure(gen_experiment(world, rep, e, e % n_sites, cfg)) for e in range(n_exp)]
                R, V = verdicts(rows, random.Random(SEED + rep))
                for q, v in V.items():
                    tally[q][v] += 1
                if rep == 0:
                    first = (describe(rows), R)
            D, R = first
            f = lambda k: "n/a" if not R.get(k) else f"{R[k]['median']:.2f} [{R[k]['lo']:.2f}, {R[k]['hi']:.2f}] n={R[k]['n']}"
            print(f"  world {world}: speed ratio {f('speed_ratio')} | leak gap {f('leak_gap')} | after onset {f('leak_gap_after_onset')} | rise index {f('rise_index')}")
            for q in tally:
                print(f"      {q.split('?')[0][:2]}{' (after onset)' if 'puddles' in q else ''}: " + "; ".join(f"{v} x{n}" for v, n in tally[q].most_common()))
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
    check("time to a level is counted from the start of water, in a straight line between readings", abs(crossing(run, s[0], 15.0) - 5.0) < 1e-9)
    late = dict(run, t=[t + 9.0 for t in run["t"]])
    check("if the first reading is already past the level, the time is read between time zero and that reading, not as zero",
          crossing(dict(late, q=[40.0] * 30), steps(late)[0], 20.0) == 5.0)
    check("a step still rising is not counted as settled, and a flat one is", settled(run, s[0]) is False and settled(run, s[1]) is True
          and settled(run, s[1], strict=False) is True)
    messy = dict(run, t=list(reversed(run["t"])), rain=list(reversed(run["rain"])), q=list(reversed(run["q"])))
    messy["q"][3] = None; messy["q"][5] = float("nan"); messy["rain"][7] = 0.0
    c = clean(messy)
    check("readings out of order are sorted; missing or not-a-number values and a zero rate in mid-run are left out",
          c["t"] == sorted(c["t"]) and len(c["t"]) == 27 and len(steps(c)) == 2)
    rr = dict(kind="dry", t=[4.0, 5.0, 6.0, 7.0], rain=[65.0] * 4, q=[3.0, 6.0, 9.0, 12.0], t_runoff=3.0)
    check("where the time runoff began is recorded, the rise is read from there, not from time zero",
          abs(crossing(rr, steps(rr)[0], 1.5) - 3.5) < 1e-9 and abs(crossing(dict(rr, t_runoff=None), steps(rr)[0], 1.5) - 2.0) < 1e-9)
    # the law's own speed-up: a store that leaks completely in the pause predicts no speed-up; one that does not leak predicts a full one
    check("a plot that settles fast and sends back little is predicted to forget the first dose", speedup_predicted(2.0, 0.2, 45.0, 45.0) > 0.99)
    check("a plot that sends back almost everything is predicted to remember it", speedup_predicted(2.0, 0.999, 45.0, 45.0) < 0.05)
    # an exact plain-law experiment, no noise: the measured gaps should be near zero and the rise index near one
    rows = [measure(gen_experiment("plain", 0, e, e % 23, dict(noise=0.01, lag=0.05, hold_min=40.0, read_lo=0.3, read_hi=0.5, pause_recorded=True))) for e in range(60)]
    lg = sorted(r["leak_gap"] for r in rows if "leak_gap" in r); ri = sorted(r["rise_index"] for r in rows if "rise_index" in r)
    check(f"exact plain-law experiments: median leak gap {lg[len(lg)//2]:+.3f} (want about 0), median rise index {ri[len(ri)//2]:.3f} (want about 1)",
          abs(lg[len(lg) // 2]) < 0.05 and abs(ri[len(ri) // 2] - 1.0) < 0.05)
    two = measure(dict(site=0, plot=0, runs=[dict(kind="dry", t=[1.0], rain=[65.0], q=[1.0]), dict(kind="wet", t=[1.0], rain=[65.0], q=[1.0]),
                                             dict(kind="wet", t=[1.0], rain=[65.0], q=[1.0])]))
    check("an experiment with two runs labelled wet is left out, not guessed at", "speed_ratio" not in two and two["why"])
    print("SELF-CHECK", "passed" if ok else "FAILED")
    return ok


if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] == "selfcheck":
        sys.exit(0 if selfcheck() else 1)
    elif sys.argv[1] == "madeup":
        madeup(int(sys.argv[2]) if len(sys.argv) > 2 else 6)
    elif sys.argv[1] == "madeup-like-table":
        for rules in ("frozen", "adapted"):
            print(f"\n################ rules: {rules}")
            set_rules(rules)
            madeup(int(sys.argv[2]) if len(sys.argv) > 2 else 3, variants=LIKE_TABLE)
