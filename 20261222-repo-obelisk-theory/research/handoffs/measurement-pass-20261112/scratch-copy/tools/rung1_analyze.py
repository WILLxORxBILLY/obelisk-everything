#!/usr/bin/env python3
"""Analysis of rung1.py output. Agent-written, 2026-11-11. Usage: python3 rung1_analyze.py <json> [brief]"""
import json, sys, math

HANDLES = ["P_anywhere", "P_now", "R", "M", "D", "B_random", "K_link", "K_link_act", "K_value", "K_value_act", "P+Kact"]
RES = 0.005      # readings closer than this are treated as equal


def truth(a):
    """Built-in truth: does the group's name figure in this agent's goal? None = not scored."""
    k = a["kind"]
    if k == "coord":
        return a["lam"] > 0
    if k == "contra":
        return True
    if k in ("indiff", "private", "complier"):
        return False
    return None


def auc(pos, neg):
    """Chance that a random 'figures' agent reads above a random 'does not' agent (ties count half)."""
    if not pos or not neg:
        return None
    allv = sorted([(v, 1) for v in pos] + [(v, 0) for v in neg])
    # rank-sum with ties
    i = 0; rs = 0.0; n = len(allv)
    while i < n:
        j = i
        while j < n and allv[j][0] == allv[i][0]:
            j += 1
        r = (i + j + 1) / 2.0
        rs += r * sum(1 for k in range(i, j) if allv[k][1] == 1)
        i = j
    return (rs - len(pos) * (len(pos) + 1) / 2.0) / (len(pos) * len(neg))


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
    mx, my = sum(rx) / n, sum(ry) / n
    sxx = sum((a - mx) ** 2 for a in rx); syy = sum((b - my) ** 2 for b in ry)
    if sxx == 0 or syy == 0:
        return float("nan")
    return sum((a - mx) * (b - my) for a, b in zip(rx, ry)) / math.sqrt(sxx * syy)


def mean(v):
    v = [x for x in v if x is not None]
    return sum(v) / len(v) if v else float("nan")


def load(path):
    d = json.load(open(path))
    ags = [a for r in d["runs"] for a in r["agents"]]
    return d, ags


def sel(ags, window=None, kind=None, fam=None, pred=None):
    out = ags
    if window is not None:
        out = [a for a in out if a["window"] == (("plan_" + window) if fam == "plan" else window)]
    elif fam is not None:
        out = [a for a in out if a["family"] == fam]
    if kind is not None:
        out = [a for a in out if a["kind"] == kind]
    if pred is not None:
        out = [a for a in out if pred(a)]
    return out


def get(a, h):
    if h == "P+Kact":            # fixed combination, stated before the full run
        if a.get("K_value_act") is None:
            return None
        return a["P_anywhere"] + max(0.0, a["K_value_act"])
    return a.get(h)


def vals(ags, h):
    return [round(get(a, h) / RES) * RES for a in ags if get(a, h) is not None]


CONTRASTS = [
    ("settled coordinators vs indifferent", lambda A, f: (sel(A, "all_coord", "coord", f), sel(A, "all_indiff", "indiff", f))),
    ("turbulent-history coordinators vs indifferent", lambda A, f: (sel(A, "all_coord_turb", "coord", f), sel(A, "all_indiff", "indiff", f))),
    ("contrarians vs indifferent", lambda A, f: (sel(A, "coord_contra", "contra", f), sel(A, "all_indiff", "indiff", f))),
    ("coordinators vs private-goal, same group", lambda A, f: (sel(A, "private_mix", "coord", f), sel(A, "private_mix", "private", f))),
    ("5 coordinators vs 19 indifferent, same group", lambda A, f: (sel(A, "thin", "coord", f), sel(A, "thin", "indiff", f))),
    ("coordinators vs compliers behind one enforcer", lambda A, f: (sel(A, "enf_mixed", "coord", f), sel(A, "enf_mixed", "complier", f))),
    ("coordinators vs compliers, separate enforced groups", lambda A, f: (sel(A, "enf_coord", "coord", f), sel(A, "enf_complier", "complier", f))),
    ("coordinators under takeover (8 of 24) vs indifferent", lambda A, f: (sel(A, "takeover8", "coord", f), sel(A, "all_indiff", "indiff", f))),
    ("ALL figures vs ALL does-not", lambda A, f: ([a for a in sel(A, fam=f) if truth(a) is True], [a for a in sel(A, fam=f) if truth(a) is False])),
]


def main():
    path = sys.argv[1]; brief = len(sys.argv) > 2
    d, A = load(path)
    if len(sys.argv) > 3 and sys.argv[3] == "holdout":
        A = [a for a in A if a["seed"] != 0]          # seed 0 was seen in the smoke run
        d["runs"] = [r for r in d["runs"] if r["seed"] != 0]
    print(f"variant {d['variant']}  runs {len(d['runs'])}  agents {len(A)}  cfg {{H:{d['cfg']['H']}, tau:{d['cfg']['tau']}, eps:{d['cfg']['eps']}, bias:{d['cfg']['bias']}}}")
    for fam, label in (("habit", "HABIT LEARNERS (trial and error)"), ("plan", "PLANNERS (know their payoff, predict partners)")):
        print(f"\n================ {label} ================")
        if not brief:
            print("\nMeans by window and kind  (n agents; uses = share of choices using the group's name)")
            print(f"{'window':16s} {'kind':9s} {'n':>4s} {'uses':>5s} " + " ".join(f"{h[:10]:>10s}" for h in HANDLES))
            wins = []
            for a in sel(A, fam=fam):
                if a["window"] not in wins:
                    wins.append(a["window"])
            for w in wins:
                kinds = []
                for a in A:
                    if a["window"] == w and a["kind"] not in kinds:
                        kinds.append(a["kind"])
                for k in kinds:
                    g = [a for a in A if a["window"] == w and a["kind"] == k]
                    print(f"{w.replace('plan_',''):16s} {k:9s} {len(g):4d} {mean([a['uses_X'] for a in g]):5.2f} " +
                          " ".join(f"{mean(vals(g, h)):10.3f}" for h in HANDLES))
        print("\nChance that a 'figures' agent reads above a 'does not' agent (1.00 perfect, 0.50 useless)")
        print(f"{'contrast':54s} " + " ".join(f"{h[:10]:>10s}" for h in HANDLES))
        for name, fn in CONTRASTS:
            pos, neg = fn(A, fam)
            row = []
            for h in HANDLES:
                v = auc(vals(pos, h), vals(neg, h))
                row.append("       n/a" if v is None else f"{v:10.2f}")
            print(f"{name:54s} " + " ".join(row) + f"   (n {len(pos)} vs {len(neg)})")
        g = [a for a in sel(A, "graded", fam=fam)]
        if g:
            print("\nGraded group: rank agreement between built-in share (0, .25, .5, .75, 1) and each reading")
            print(" " * 55 + " ".join(f"{spearman([a['lam'] for a in g if get(a, h) is not None], vals(g, h)):10.2f}" for h in HANDLES))
        if not brief:
            ind = sel(A, "all_indiff", "indiff", fam)
            print("\nIndifferent agents: mean reading and share of agents above 0.01")
            print(" " * 55 + " ".join(f"{mean(vals(ind, h)):10.3f}" for h in HANDLES))
            print(" " * 55 + " ".join(f"{(sum(1 for v in vals(ind, h) if v > 0.01) / max(1, len(vals(ind, h)))):10.2f}" for h in HANDLES))
            pm = sel(A, "private_mix", "private", fam)
            for lab, pr in (("private name IS the group's name", True), ("private name is NOT the group's name", False)):
                gg = [a for a in pm if a["private_is_X"] is pr]
                if gg:
                    print(f"Private-goal agents, {lab} (n {len(gg)}): " + " ".join(f"{h[:10]}={mean(vals(gg, h)):.3f}" for h in HANDLES))
            print("\nRemoving the enforcer: share using the group's name before, just after, and later")
            for r in d["runs"]:
                if "removal" in r and r["seed"] == 0 and r["agents"][0]["family"] == fam:
                    pass
            for w in ("enf_coord", "enf_complier", "enf_mixed"):
                ww = ("plan_" + w) if fam == "plan" else w
                rs = [r for r in d["runs"] if r["window"] == ww]
                for k in ("coord", "complier"):
                    xs = [r["removal"][k] for r in rs if k in r.get("removal", {})]
                    if xs:
                        print(f"  {w:14s} {k:9s} before {mean([x['before'] for x in xs]):.2f}  just after {mean([x['early'] for x in xs]):.2f}  later {mean([x['late'] for x in xs]):.2f}")
            print("\nTakeover by a committed minority: remaining coordinators")
            for w in ("all_coord", "takeover4", "takeover8", "takeover12"):
                gg = sel(A, w, "coord", fam)
                if gg:
                    print(f"  {w:12s} uses the original name {mean([a['uses_X'] for a in gg]):.2f}   " + " ".join(f"{h[:10]}={mean(vals(gg, h)):.3f}" for h in HANDLES))


if __name__ == "__main__":
    main()
