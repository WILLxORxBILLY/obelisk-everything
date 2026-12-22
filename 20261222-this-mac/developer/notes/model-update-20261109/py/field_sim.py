"""Runs FIELD-SIMULATION-PLAN.md exactly as declared (sha256 in FIELD-SIMULATION-PLAN.sha256).
Agent-written 2026-11-09. Standard library only. Usage: python3 -E -s -B field_sim.py OUTDIR"""
import json
import os
import sys

from field_law import QUADRANTS, DiracRing, ThresholdField, ring_dist

S_END = 300
TRIG = 10
ORDER = ["outer", "input", "inner", "output"]


def quad_series(history, weight=lambda v: v):
    out = {q: [] for q in QUADRANTS}
    for row in history:
        for q, cells in QUADRANTS.items():
            out[q].append(sum(weight(row[j]) for j in cells))
    return out


def first_arrival(series, thr):
    for s in range(TRIG, len(series)):
        if series[s] >= thr:
            return s
    return None


def f1(qs, thr, sustained):
    arr = {q: first_arrival(qs[q], thr) for q in ORDER}
    seq = [arr[q] for q in ORDER]
    ordered = all(v is not None for v in seq) and all(seq[i] < seq[i + 1] for i in range(3))
    return arr, ordered and sustained


def run_C(chi, load, trigger):
    f = ThresholdField(chi=chi, load=load, trigger=(TRIG, 0, 2.0) if trigger else None)
    for _ in range(S_END):
        f.step()
    qM = quad_series(f.history["M"])
    qK = quad_series(f.history["K"])
    totM = [sum(r) for r in f.history["M"]]
    totK = [sum(r) for r in f.history["K"]]
    sustained = all(any(qM[q][s] >= 1 for s in range(58, 83)) for q in ORDER)
    arr, ok = f1(qM, 1, sustained)
    firstM = next((s for s in range(TRIG, len(totM)) if totM[s] > 0), None)
    firstK = next((s for s in range(TRIG, len(totK)) if totK[s] > 0), None)
    after = sum(totM[TRIG:]) + sum(totK[TRIG:])
    late = sum(totM[110:]) + sum(totK[110:])
    return dict(history=f.history, quadM=qM, quadK=qK, totM=totM, totK=totK, arrival=arr, sustained=sustained,
                F1=ok, firstM=firstM, firstK=firstK, K_total=sum(totK), p=(late / after if after else None),
                order_total=f.order.total())


def run_P(spinor):
    w = DiracRing(start=TRIG, spinor=spinor)
    norms, outside = [], 0.0
    for _ in range(S_END):
        w.step()
        if w.s > TRIG:
            norms.append(sum(w.density()))
    for s, dens in enumerate(w.history):
        for x, p in enumerate(dens):
            if s > TRIG and ring_dist(x, 0, 24) > s - TRIG:
                outside = max(outside, p)
    qP = quad_series(w.history)
    arr, ok = f1(qP, 0.01, True)
    return dict(history=w.history, quad=qP, arrival=arr, F1=ok, max_norm_error=max(abs(n - 1) for n in norms),
                max_outside_cone=outside)


def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    C = {"C1": run_C(0.5, 0.0, True), "C1b": run_C(0.5, 0.0, False), "C2": run_C(0.0, 0.0, True),
         "C2b": run_C(0.0, 0.0, False), "C3": run_C(0.5, 0.3, True), "C3b": run_C(0.5, 0.3, False)}
    P = {"P1": run_P((2 ** -0.5, 2 ** -0.5)), "P2": run_P((0.0, 1.0))}
    ev = {
        "F1": {k: C[k]["F1"] for k in ("C1", "C2", "C3")} | {k: P[k]["F1"] for k in ("P1", "P2")},
        "arrivals": {k: C[k]["arrival"] for k in ("C1", "C2", "C3")} | {k: P[k]["arrival"] for k in ("P1", "P2")},
        "sustained": {k: C[k]["sustained"] for k in ("C1", "C2", "C3")},
        "F2_C1": (C["C1"]["firstK"] is not None and C["C1"]["firstM"] is not None
                  and C["C1"]["firstK"] > C["C1"]["firstM"] and C["C1"]["K_total"] > 0),
        "F2_detail": {"firstM": C["C1"]["firstM"], "firstK": C["C1"]["firstK"], "K_total": C["C1"]["K_total"]},
        "F3": (C["C3"]["p"] is not None and C["C1"]["p"] is not None and C["C3"]["p"] > C["C1"]["p"]),
        "F3_detail": {"p_C1": C["C1"]["p"], "p_C3": C["C3"]["p"]},
        "F2_F3_family_P": "not expressible: the walk is closed and unitary (no load, no fading, no second species)",
        "sanity": {"no_trigger_activity": {k: sum(C[k]["totM"]) + sum(C[k]["totK"]) for k in ("C1b", "C2b", "C3b")},
                   "P_norm_error": {k: P[k]["max_norm_error"] for k in P},
                   "P_outside_cone": {k: P[k]["max_outside_cone"] for k in P}},
        "activity_totals": {k: {"M": sum(C[k]["totM"]), "K": sum(C[k]["totK"]),
                                "last_M_moment": max([s for s, v in enumerate(C[k]["totM"]) if v] or [None])}
                            for k in ("C1", "C2", "C3")},
    }
    json.dump(ev, open(os.path.join(out, "evaluation.json"), "w"), indent=1)
    json.dump({k: {"M": v["history"]["M"], "K": v["history"]["K"]} for k, v in C.items()},
              open(os.path.join(out, "C-histories.json"), "w"))
    json.dump({k: v["history"] for k, v in P.items()}, open(os.path.join(out, "P-histories.json"), "w"))
    print(json.dumps(ev, indent=1))


if __name__ == "__main__":
    main()
