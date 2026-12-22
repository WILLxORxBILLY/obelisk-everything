"""Sweep the integrated law (UNIFIED-MODEL-20261109 §5, canonical options) across wide ranges of every declared
constant, and measure on window-level quadrant records (what data would look like) the signatures that could
refute it. Agent-written 2026-11-09 (CST) on Billy's order "then why dont you fucking work on shit" (about 17:20).
Imports notes/model-update-20261109/py read-only. Nothing fitted; no data touched; every record is simulated.

Pinned 2026-11-09 about 18:35 CST (agent-written), after Billy's rulings of 18:08 changed two defaults of the law:
sweep-1 ran the law as it stood before them, so build() and clock() default to law="record" (symmetric_poles=False in
the field, calendar_relax=False in the clock), which reproduces sweep-1, recovery-1 and longrun-1 exactly.
law="two_timescale" is Ruling 1 alone (calendar relaxation in the clock, the poles as before); law="canonical" is the
law with every 18:08 default (symmetric poles; fatigue and gates relaxing per calendar window).
"""
import json, math, os, random, sys, time
from multiprocessing import Pool

LAW = os.path.abspath(os.path.join(os.path.dirname(__file__), "../../model-update-20261109/py"))
sys.path.insert(0, LAW)
from integrated_law import IntegratedField          # noqa: E402
from clock_gate import GatedClock, forbidden_firings  # noqa: E402

N, Q = 24, 4
QW = N // Q


def sample(rng):
    return dict(
        chi=rng.uniform(0.05, 0.95), G=rng.choice([0.0, rng.uniform(0.0, 0.5)]), theta=rng.uniform(0.6, 1.4),
        R=rng.choice([2, 3, 4, 5]), tau_F=math.exp(rng.uniform(math.log(20), math.log(400))),
        phi=rng.uniform(0.02, 0.4), kE=rng.uniform(0.0, 0.3), kK=rng.uniform(0.1, 1.5),
        beta=rng.choice([None, None, rng.choice([6, 10, 20, 40])]),
        pi0=rng.uniform(0.05, 0.9), alpha=rng.uniform(0.5, 6.0), kappa_pi=rng.uniform(0.0, 0.5),
        gamma=rng.uniform(0.01, 0.5), lam=rng.uniform(0.01, 0.5),
        kappa=rng.uniform(0.1, 0.6), S_max=rng.choice([3, 4, 5, 6, 7, 8]), amp=rng.uniform(1.0, 4.0),
        cell=rng.randrange(N))


LAWS = ("record", "two_timescale", "canonical")


def build(c, seed, law="record"):
    if law not in LAWS:
        raise ValueError(law)
    pins = {} if law == "canonical" else dict(symmetric_poles=False)
    f = IntegratedField(n=N, chi=c["chi"], load=c["G"], theta=c["theta"], refractory=c["R"], tau_F=c["tau_F"],
                        phi=c["phi"], kappa_E=c["kE"], kappa_K=c["kK"], trigger=None, beta=c["beta"], seed=seed,
                        pi_law=dict(pi0=c["pi0"], alpha=c["alpha"], gamma=c["gamma"], lam=c["lam"],
                                    kappa_pi=c["kappa_pi"]), **pins)
    return f


def clock(f, c, seed, law="record"):
    """The gated clock of the sweep, k0 = 0, with the first trigger waiting in window 0."""
    if law not in LAWS:
        raise ValueError(law)
    return GatedClock(f, kappa=c["kappa"], S_max=c["S_max"], seed=seed + 7, events={0: [(c["cell"], c["amp"])]},
                      calendar_relax=(law != "record"))


def dark(f, clk):
    return f.persuasive_uptake() == 0 and not clk.pending


def episode(f, clk, t0, maxw):
    """Deliver nothing new; run windows from t0 until the ring is dark with nothing waiting, or maxw windows."""
    rows, t = [], t0
    while True:
        s0 = f.s
        clk.window(t)
        ticks = clk.ticks[-1]
        yM = [sum(f.history["M"][s][i] for s in range(s0 + 1, f.s + 1)) for i in range(N)]
        yK = [sum(f.history["K"][s][i] for s in range(s0 + 1, f.s + 1)) for i in range(N)]
        rows.append((t, ticks, yM, yK))
        t += 1
        if (dark(f, clk) and t > t0 + 1) or len(rows) >= maxw:
            return rows, t


def quad(row):
    return [sum(row[q * QW:(q + 1) * QW]) for q in range(Q)]


def measure(rows, cell, c):
    """Signatures on the window-level quadrant record of one episode (first row = the event's window)."""
    out = {}
    qM = [quad(r[2]) for r in rows]
    qK = [quad(r[3]) for r in rows]
    totM, totK = sum(map(sum, qM)), sum(map(sum, qK))
    out["firings_M"], out["firings_K"], out["windows"] = totM, totK, len(rows)
    out["moments"] = sum(r[1] for r in rows)
    q0 = cell // QW
    # loop order is decreasing cell index, so decreasing quadrant index: q0 -> q0-1 -> q0-2 -> q0-3
    first = []
    for q in range(Q):
        w = next((k for k, v in enumerate(qM) if v[q] > 0), None)
        first.append(w)
    out["first_M"] = first
    out["first_K"] = [next((k for k, v in enumerate(qK) if v[q] > 0), None) for q in range(Q)]
    # spread: how many quadrants the movement reached
    out["reach"] = sum(w is not None for w in first)
    # onset order along the loop from the trigger's quadrant
    seq = [first[(q0 - k) % Q] for k in range(1, Q)]
    ok_weak = all(a is not None for a in seq) and seq[0] <= seq[1] <= seq[2]
    ok_strict = all(a is not None for a in seq) and seq[0] < seq[1] < seq[2]
    rev = [first[(q0 + k) % Q] for k in range(1, Q)]
    rev_strict = all(a is not None for a in rev) and rev[0] < rev[1] < rev[2]
    out["onset_loop_weak"], out["onset_loop_strict"], out["onset_reverse_strict"] = ok_weak, ok_strict, rev_strict
    # direction: summed wrapped phase advance of the k=1 quadrant harmonic, window to window (negative = loop order)
    adv, prev = 0.0, None
    for v in qM:
        z = sum(v[q] * complex(math.cos(math.pi / 2 * (q + 0.5)), math.sin(math.pi / 2 * (q + 0.5))) for q in range(Q))
        if abs(z) > 1e-9:
            ph = math.atan2(z.imag, z.real)
            if prev is not None:
                d = (ph - prev + math.pi) % (2 * math.pi) - math.pi
                adv += d
            prev = ph
    out["phase_adv_deg"] = math.degrees(adv)
    # cell-level ground truth direction is not available to data; window-level counts only from here on
    # counter lag: per quadrant, first K window >= first M window (K never seen before M there)
    lag = []
    for q in range(Q):
        fm, fk = first[q], out["first_K"][q]
        if fk is not None:
            lag.append(fm is not None and fk >= fm)
    out["counter_never_leads"] = all(lag) if lag else None
    fK = [w for w in out["first_K"] if w is not None]
    fM = [w for w in first if w is not None]
    out["counter_global_lag"] = None if not fK else (bool(fM) and min(fK) >= min(fM))
    # refractory cap and consecutive-window rule (CLOCK-ALIASING A5), with the true ticks, both species
    ticks = [r[1] for r in rows]
    bM = forbidden_firings([r[2] for r in rows], ticks, R=c["R"])
    bK = forbidden_firings([r[3] for r in rows], ticks, R=c["R"])
    out["forbidden"] = bM[0] + bK[0]
    # the same cap with only S_max known (what data could use): quadrant count per window per species
    cap = QW * (-(-c["S_max"] // (c["R"] + 1)))
    out["quad_cap_viol"] = sum(v > cap for row in qM + qK for v in row)
    # light-cone speed: the opposite quadrant cannot light before ceil(dmin / S_max) windows after delivery
    opp = (q0 + 2) % Q
    cells_opp = range(opp * QW, (opp + 1) * QW)
    dmin = min(min(abs(cell - j) % N, N - abs(cell - j) % N) for j in cells_opp)
    need = math.ceil(dmin / c["S_max"])
    # delivery happens at the first tick; window index of first tick
    k0 = next((k for k, r in enumerate(rows) if r[1] > 0), None)
    fo = first[opp]
    out["speed_viol"] = (k0 is not None and fo is not None and fo - k0 < need - 1)
    out["first_tick_window"] = k0
    return out


def run(args):
    idx, seed = args
    rng = random.Random(seed)
    c = sample(rng)
    gap = rng.choice([1, 5, 40])
    f = build(c, seed)
    clk = clock(f, c, seed)
    t0 = time.time()
    rows1, t = episode(f, clk, 0, 150)
    ended1 = dark(f, clk)
    rec = dict(idx=idx, seed=seed, const=c, gap=gap, ended1=ended1)
    rec["ep1"] = measure(rows1, c["cell"], c)
    # state frozen across a quiet gap? (only meaningful when the ring went dark)
    if ended1:
        snap = (f.s, [list(f.F["M"]), list(f.F["K"])], list(f.pi))
        for k in range(gap):
            clk.window(t + k)
        rec["frozen_over_gap"] = (f.s, [list(f.F["M"]), list(f.F["K"])], list(f.pi)) == snap and sum(clk.ticks[-gap:]) == 0
        t += gap
        clk.events[t] = [(c["cell"], c["amp"])]
        rows2, t = episode(f, clk, t, 150)
        rec["ended2"] = dark(f, clk)
        rec["ep2"] = measure(rows2, c["cell"], c)
    rec["secs"] = round(time.time() - t0, 3)
    return rec


if __name__ == "__main__":
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 40
    base = int(sys.argv[2]) if len(sys.argv) > 2 else 900000
    out = sys.argv[3] if len(sys.argv) > 3 else "sweep.jsonl"
    with Pool(max(1, os.cpu_count() - 2)) as p, open(out, "w") as fh:
        for rec in p.imap_unordered(run, [(k, base + k) for k in range(n)], chunksize=2):
            fh.write(json.dumps(rec) + "\n")
    print("done", n, out)
