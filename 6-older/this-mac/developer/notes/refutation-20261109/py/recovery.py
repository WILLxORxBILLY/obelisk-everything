"""What brings an exhausted ring back? Replays sweep-1 runs whose first episode ended after more than 120 movement
firings, then, before the same trigger again: (A) quiet calendar windows under the law's clock (k0 = 0);
(B) quiet windows under version 8's P5 clock (k0 = 1 moment per window), kept for comparison only;
(C) the law's clock with one small outside event (amplitude 0.5, random cell) per window. Agent-written 2026-11-09.

Added about 18:40 CST (agent-written), on Billy's rulings of 18:08 CST (notes/reconciliation-20261107/DECISIONS.md):
(D) the two-timescale clock: the first episode replayed exactly as in A to C (the law as it stood before 18:08), then
    quiet windows under the clock with k0 = 0 and calendar_relax=True (Ruling 1: fatigue and resting gates relax once
    per calendar window; the wave state and the order step only on moments), and the repeat under the same clock. The
    poles stay as in the record, so D isolates Ruling 1;
(E) the two-timescale law from the start (Ruling 1 alone: law="two_timescale", the clock with k0 = 0 and
    calendar_relax=True in every window, the poles as before), same constants and seeds. Its first episode is simulated
    afresh under the same law as its repeat, so the ratio compares like with like (in D the repeat has calendar
    relaxation inside it and the recorded first episode had none);
(F) the law with every 18:08 default from the start (law="canonical": symmetric poles and calendar relaxation).
In E and F, runs whose first episode does not end within 150 windows get no repeat (ended1 = False).
A, B and C run the law as it stood before 18:08 (law="record"), so they reproduce recovery-1.jsonl exactly.

  python3 -B recovery.py [out.jsonl] [arms]     default ../runs/recovery-2.jsonl; arms: a comma list from A..F
"""
import json, random, sys
from multiprocessing import Pool
from sweep import build, clock, episode, dark, measure

ARMS = (("A", 400), ("B", 40), ("B", 400), ("C", 40), ("C", 400), ("D", 40), ("D", 400), ("E", 40), ("E", 400),
        ("F", 40), ("F", 400))
FRESH = {"E": "two_timescale", "F": "canonical"}      # arms whose first episode is simulated afresh, and their law


def wave_state(f):
    """Everything that steps only on moments (Ruling 1): moment index, activity, refractory counts, the order's
    record and what each cell has read of it."""
    return (f.s, {X: list(f.a[X]) for X in "MK"}, {X: list(f.ref[X]) for X in "MK"},
            {t: [list(r) for r in f.order.cum[t]] for t in f.order.cum},
            {k: list(v) for k, v in f.read_prev.items()})


def arm(r, kind, W):
    c = r["const"]; seed = r["seed"]
    law = FRESH.get(kind, "record")
    f = build(c, seed, law)
    clk = clock(f, c, seed, law)
    rows1, t = episode(f, clk, 0, 150)
    out = dict(idx=r["idx"], kind=kind, W=W)
    if kind in FRESH:
        m1 = measure(rows1, c["cell"], c)
        out.update(ended1=dark(f, clk), reach1=m1["reach"])
        if not out["ended1"]:
            out.update(e1=m1["firings_M"], e2=None, reach2=None, moments=None, bg=None)
            return out
        e1 = m1["firings_M"]
    else:
        assert dark(f, clk)
        e1 = measure(rows1, c["cell"], c)["firings_M"]
    rng = random.Random(seed + 99)
    s0 = f.s
    if kind == "B":
        clk.k0 = 1.0
    if kind == "D":
        clk.calendar_relax = True                      # Ruling 1 from the end of the recorded first episode on
    before, F0 = wave_state(f), sum(f.F["M"]) + sum(f.F["K"])
    for k in range(W):
        if kind == "C":
            clk.events[t + k] = [(rng.randrange(24), 0.5)]
        clk.window(t + k)
    bg = sum(sum(f.history["M"][s]) for s in range(s0 + 1, f.s + 1))
    moments = f.s - s0
    if kind in ("D", "E", "F"):
        F1 = sum(f.F["M"]) + sum(f.F["K"])
        out.update(wave_frozen=(wave_state(f) == before), F_kept=(F1 / F0 if F0 else None),
                   pi_cell=f.pi[c["cell"]], pi0=c["pi0"])
    t += W
    clk.k0 = 0.0
    clk.events[t] = [(c["cell"], c["amp"])]
    rows2, _ = episode(f, clk, t, 150)
    m2 = measure(rows2, c["cell"], c)
    out.update(e1=e1, e2=m2["firings_M"], reach2=m2["reach"], moments=moments, bg=bg)
    return out


def job(a):
    return arm(*a)


if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else "../runs/recovery-2.jsonl"
    kinds = set(sys.argv[2].split(",")) if len(sys.argv) > 2 else set("ABCDEF")
    R = [json.loads(l) for l in open("../runs/sweep-1.jsonl")]
    pick = [r for r in R if r["ep1"]["reach"] == 4 and r.get("ended1") and r["ep1"]["firings_M"] > 120][:240]
    jobs = [(r, k, W) for r in pick for k, W in ARMS if k in kinds]
    with Pool(6) as p, open(out, "w") as fh:
        for rec in p.imap_unordered(job, jobs, chunksize=4):
            fh.write(json.dumps(rec) + "\n")
    print("done", len(jobs), out)
