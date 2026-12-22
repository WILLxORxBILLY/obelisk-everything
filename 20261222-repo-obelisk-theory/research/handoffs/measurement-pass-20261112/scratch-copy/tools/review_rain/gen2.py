"""Reviewer's copy of the generator with extra worlds/knobs. Imports measure/verdicts unchanged from rt.py (a copy)."""
import math, random, zlib, sys
import rt
from rt import BASE, PAUSE

DEF = dict(lag=1.5, hollow=0.0, hollow_drain=0.0, m_mu=math.log(70.0), m_sd=0.5, noise=2.0,
           read=(0.7, 2.5), first_read=(0.5, 1.5), steady_min=8.0, steady_back=5.0, rate_bias=0.0,
           pause=PAUSE, transport=0.0, steps=(65.0, 100.0, 125.0, 150.0, 180.0), k_lo=0.10, k_hi=0.30)

def gen(world, seed, eid, site, o):
    o = dict(DEF, **o)
    rng = random.Random(zlib.crc32(f"{world}|{seed}|{eid}|{sorted(o.items())}".encode()))
    m = math.exp(rng.gauss(o["m_mu"], o["m_sd"]))
    k65 = rng.uniform(o["k_lo"], o["k_hi"])
    lam = k65 / (1.0 + BASE / m); kap = lam / m
    Ks = math.exp(rng.gauss(math.log(25.0), 0.5)); G = rng.uniform(5.0, 20.0)
    mu = math.exp(rng.gauss(math.log(60.0), 0.5)); puddle_cap = rng.uniform(1.0, 3.0)
    slow_gain = rng.uniform(0.02, 0.06)
    hollow_cap = o["hollow"] * rng.uniform(0.5, 1.5)
    st = dict(rho=0.0, F=0.5, puddle=0.0, slow=0.0, route=0.0, hol=0.0)
    dt = 0.05
    buf = []  # pure transport delay buffer
    nd = int(round(o["transport"] / dt))
    def advance(I, minutes, record=None, t0=0.0, hold=False):
        next_read = t0 + rng.uniform(*o["first_read"])
        n = int(round(minutes / dt)); trail = []
        for j in range(int(round(60.0 / dt)) if hold else n):
            t = t0 + (j + 1) * dt
            if hold:
                trail.append(st["route"]); back = int(round(o["steady_back"] / dt))
                if j * dt >= o["steady_min"] and len(trail) > back and abs(trail[-1] - trail[-1 - back]) < 0.02 * I + 0.5:
                    return t - dt
            if world in ("plain", "two_stores"):
                m_eff = m / (1.0 + slow_gain * st["slow"]) if world == "two_stores" else m
                kap_e = lam / m_eff
                run = I * st["rho"]
                st["rho"] += dt * (kap_e * I * (1.0 - st["rho"]) - lam * st["rho"])
                st["rho"] = min(1.0, max(0.0, st["rho"]))
                st["slow"] += dt * ((I - run) / 60.0 - st["slow"] / 1440.0)
            elif world == "physics":
                cap = Ks * (1.0 + G / max(st["F"], 0.05))
                supply = I + (st["puddle"] / dt) * 60.0 if I == 0 else I
                inf = min(supply, cap); st["F"] += dt * inf / 60.0
                excess = max(0.0, I - inf)
                if I == 0:
                    st["puddle"] = max(0.0, st["puddle"] - dt * inf / 60.0); run = 0.0
                else:
                    fill = min(excess * dt / 60.0, puddle_cap - st["puddle"]); st["puddle"] += fill; run = excess - fill * 60.0 / dt
            else:
                excess = I - mu * (1.0 - math.exp(-I / mu)) if I > 0 else 0.0
                if I == 0:
                    st["puddle"] = max(0.0, st["puddle"] - dt * puddle_cap / 20.0); run = 0.0
                else:
                    fill = min(excess * dt / 60.0, puddle_cap - st["puddle"]); st["puddle"] += fill; run = excess - fill * 60.0 / dt
            # extra: hollows that must fill before runoff leaves the plot (mm), draining at hollow_drain mm/min when no runoff feeds them
            if hollow_cap > 0:
                if I > 0:
                    fill = min(run * dt / 60.0, hollow_cap - st["hol"]); st["hol"] += fill; run = run - fill * 60.0 / dt
                else:
                    st["hol"] = max(0.0, st["hol"] - dt * o["hollow_drain"])
            if nd:
                buf.append(run); run = buf.pop(0) if len(buf) > nd else 0.0
            st["route"] += dt * (run - st["route"]) / o["lag"]
            if record is not None and t >= next_read:
                record["t"].append(t)
                record["rain"].append(I * (1 + o["rate_bias"]) * (1.0 + rng.gauss(0, 0.02)) if I > 0 else 0.0)
                record["q"].append(max(0.0, st["route"] + rng.gauss(0, o["noise"])))
                next_read = t + rng.uniform(*o["read"])
        return t0 + (60.0 if hold else minutes)
    dry = dict(kind="dry", mode="rain", t=[], rain=[], q=[]); advance(BASE, 45.0, dry)
    advance(0.0, o["pause"])
    wet = dict(kind="wet", mode="rain", t=[], rain=[], q=[]); t = 0.0
    for I in o["steps"]:
        t = advance(I, 0.0, wet, t, hold=True)
    return dict(site=site, plot=eid, burned=False, runs=[dry, wet])

def run_world(world, o, reps=3, n_exp=272, n_sites=23, verbose=False):
    from collections import Counter, defaultdict
    tally = defaultdict(Counter); meds = defaultdict(list)
    for rep in range(reps):
        rows = [rt.measure(gen(world, rep, e, e % n_sites, o)) for e in range(n_exp)]
        R, V = rt.verdicts(rows, random.Random(rep))
        for q, v in V.items(): tally[q][v] += 1
        for k in ("Q0", "Q1", "Q2", "Q3_rise", "Q3_hyp_vs_exp"):
            if R[k]: meds[k].append((round(R[k]["median"], 3), R[k]["n"]))
    short = {"Q0": "Q0", "Q1": "Q1", "Q2": "Q2", "Q3 the": "Q3c", "Q3 (m": "Q3r"}
    out = []
    for q in tally:
        lab = next(v for kk, v in short.items() if q.startswith(kk))
        out.append(lab + ": " + "; ".join(f"{v} x{n}" for v, n in tally[q].most_common()))
    return out, dict(meds)
