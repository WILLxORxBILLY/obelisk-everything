# SPDX-License-Identifier: MIT
"""Score the run of tracker #89 against its predictions.

Run record: records/runs/20261028-rate-measurability/. Owner quintus-prime. tracker #89. WRITTEN WHILE THE RUN WAS IN
PROGRESS, before results89.json existed. It reads predtables89.json (the mechanical ranges and verdicts committed
before the run) and the hand-written ranges of predictions.md §2 (copied below, entry by entry; where §2's wording
does not say which drawing a range is for, the reading chosen here is stated beside it), and scores results89.json.

Scoring: a range holds iff the run's value lies in it (1e-9 slack); a verdict holds iff it is equal (for V4's
"X or UNDECIDABLE", iff the run gives X or UNDECIDABLE); an entry marked coin flip is counted apart, and its outcome
is shown. An entry whose run value does not exist (no passing stand, no group) is "no data".
Usage: /usr/bin/python3 -I score89.py predtables89.json results89.json > score-output.txt
"""
import json
import math
import sys

D = ("tent", "sector", "sweep")
LONG = ("E4L", "E4W", "E5L", "E5W", "E6", "H6", "B5L", "T50L", "T50W", "T57L", "T57W")
SHORT = ("B5W", "T50H")
ARMS = LONG[:7] + ("B5W",) + LONG[7:9] + ("T50H",) + LONG[9:]
OUT = {"held": 0, "missed": 0, "cf_held": 0, "cf_missed": 0, "nodata": 0}
MISSES, CF_MISSES = [], []


def rec(name, ok, cf=False, got=None, want=None):
    if ok is None:
        OUT["nodata"] += 1
        return
    k = ("cf_" if cf else "") + ("held" if ok else "missed")
    OUT[k] += 1
    if not ok:
        (CF_MISSES if cf else MISSES).append(f"{name}: got {got} want {want}")


def inr(v, lo, hi):
    return None if v is None else (lo - 1e-9 <= v <= hi + 1e-9)


def main(pt_path, res_path):
    pt = json.load(open(pt_path))
    res = json.load(open(res_path))
    tab, ver = res["tallies"], res["verdicts"]
    t1, t2, t2n, t3, t4, t4w, t4wr = (tab[k] for k in ("t1", "t2", "t2named", "t3", "t4", "t4wrong", "t4writer"))

    # ---- mechanical (predtables89.json) ----
    for k, r in pt["t1"].items():
        a, pop, sg, est, x = k.split("|")
        s = t1.get(f"{a}|{pop}|{sg}|{est}|pass|{x}", {})
        for q, rng in r.items():
            if rng is not None:
                rec(f"t1 {k} {q}", inr(s.get(q), *rng), got=s.get(q), want=rng)
    for k, r in pt["t2"].items():
        s = t2.get(k, {})
        for q, rng in r.items():
            if rng is not None:
                rec(f"t2 {k} {q}", inr(s.get(q), *rng), got=s.get(q), want=rng)
    for k, rng in pt["t3"].items():
        a, pop, sg, est, N, x = k.split("|")
        nm, wr = t3[f"{a}|{pop}|{sg}|{est}|{N}"][x]
        if rng is not None:
            rec(f"t3 {k}", inr(wr / nm if nm else None, *rng), got=(wr, nm), want=rng)
    for k, r in pt["t4"].items():
        s = t4.get(k, {})
        for q, rng in r.items():
            if rng is not None:
                rec(f"t4 {k} {q}", inr(s.get(q), *rng), got=s.get(q), want=rng)
    for vk in ("V1", "V1n", "V2", "V3", "V4"):
        for k, p in pt[vk].items():
            got = ver[vk].get(k)
            want = p["verdict"]
            ok = got in want.split(" or ") if " or " in want else got == want
            rec(f"{vk} {k}", ok, cf=p["coin_flip"], got=got, want=want)
    for c, cls in pt["item39"]["classes"].items():
        rec(f"item39 class {c} (mechanical)", ver["item39"]["classes"][c] == cls, cf=(c == "H6"),
            got=ver["item39"]["classes"][c], want=cls)
    rec("item39 overall (mechanical)", ver["item39"]["overall"] == pt["item39"]["overall"], cf=True,
        got=ver["item39"]["overall"], want=pt["item39"]["overall"])

    # ---- hand-written (predictions.md §2) ----
    def k1(a, sg, x, sub="pass"):
        return t1.get(f"{a}|spread|{sg}|KF|{sub}|{x}", {})
    # P1
    rec("P1 gate C", res["gate_c"]["pass"], got=res["gate_c"]["pass"], want=True)
    rec("P1 gate 4", res["gate4"]["pass"], got=res["gate4"]["pass"], want=True)
    rec("P1 both blocks", len(res["blocks_done"]) == 2 and not res["cut"], got=res["blocks_done"], want=2)
    rec("P1 wall 12-31 min", inr(res["wall_s"] / 60.0, 12, 31), got=round(res["wall_s"] / 60.0, 1), want=[12, 31])
    # P2 (sigma 0.01, spread, long arms)
    for a in LONG:
        for x in D:
            s = k1(a, "0.01", x)
            if not s.get("n"):
                rec(f"P2 {a} {x}", None)
                continue
            rec(f"P2 median {a} {x}", inr(s["med"], -0.02, 0.02), got=s["med"], want=[-0.02, 0.02])
            if (a, x) == ("T57W", "sweep"):
                rec(f"P2 p10 {a} {x} (about -0.4: read as -0.6..-0.2)", inr(s["p10"], -0.6, -0.2), got=s["p10"],
                    want=[-0.6, -0.2])
                rec(f"P2 p90 {a} {x}", inr(s["p90"], -0.12, 0.12), got=s["p90"], want=[-0.12, 0.12])
                rec(f"P2 in25 {a} {x}", inr(s["in25"], 0.77, 0.89), got=s["in25"], want=[0.77, 0.89])
                rec(f"P2 in10 {a} {x}", inr(s["in10"], 0.64, 0.76), got=s["in10"], want=[0.64, 0.76])
            else:
                rec(f"P2 p10..p90 {a} {x}", inr(s["p10"], -0.12, 0.12) and inr(s["p90"], -0.12, 0.12),
                    got=(s["p10"], s["p90"]), want=[-0.12, 0.12])
                if (a, x) == ("H6", "sweep"):
                    rec(f"P2 in25 {a} {x}", inr(s["in25"], 0.88, 0.96), cf=True, got=s["in25"], want=[0.88, 0.96])
                else:
                    rec(f"P2 in25 {a} {x}", inr(s["in25"], 0.91, 1.0), got=s["in25"], want=[0.91, 1.0])
                rec(f"P2 in10 {a} {x}", inr(s["in10"], 0.80, 1.0), got=s["in10"], want=[0.80, 1.0])
            sk = t1[f"{a}|spread|0.01|KS|pass|{x}"]
            rec(f"P2/W3 KS within 4 points of KF at 25% {a} {x}", abs(sk["in25"] - s["in25"]) <= 0.04 + 1e-9,
                got=(sk["in25"], s["in25"]), want="|diff| <= 0.04")
    for a in ("E4L", "E4W", "E5L", "E5W", "E6", "B5L", "T50L", "T50W", "T57L"):
        rec(f"P2 V1 25% {a}", ver["V1"][f"{a}|spread|0.01|25%"] == "PINNED", got=ver["V1"][f"{a}|spread|0.01|25%"],
            want="PINNED")
    rec("P2 V1 25% H6", ver["V1"]["H6|spread|0.01|25%"] == "PINNED", cf=True, got=ver["V1"]["H6|spread|0.01|25%"],
        want="PINNED")
    rec("P2 V1 25% T57W", ver["V1"]["T57W|spread|0.01|25%"] == "NOT PINNED", got=ver["V1"]["T57W|spread|0.01|25%"],
        want="NOT PINNED")
    for a in SHORT:
        for x in ("tent", "sector"):
            n = k1(a, "0.01", x).get("n", 0)
            rec(f"P2 {a} {x} passing < 50", n < 50, got=n, want="< 50")
            sk = k1(a, "0.01", x, "kept")
            rec(f"P2/W2 {a} {x} kept within 25% in 60-90%", inr(sk.get("in25"), 0.60, 0.90), got=sk.get("in25"),
                want=[0.60, 0.90])
        sk = k1(a, "0.01", "sweep", "kept")
        rec(f"P2 {a} sweep kept within 25% in 95-100%", inr(sk.get("in25"), 0.95, 1.0), got=sk.get("in25"),
            want=[0.95, 1.0])
        rec(f"P2 V1 {a} UNDECIDABLE", ver["V1"][f"{a}|spread|0.01|25%"] == "UNDECIDABLE",
            got=ver["V1"][f"{a}|spread|0.01|25%"], want="UNDECIDABLE")
    # P3 (sigma 0.03)
    for a in ("E4W", "E5L", "E5W", "E6", "H6", "T50W", "T57W"):
        for x in D:
            s = k1(a, "0.03", x)
            lo, hi = (0.68, 0.97) if a == "T57W" else (0.82, 1.0)
            rec(f"P3 in25 {a} {x}", inr(s.get("in25"), lo, hi), got=s.get("in25"), want=[lo, hi])
            rec(f"P3 in10 {a} {x}", inr(s.get("in10"), 0.40, 0.75), got=s.get("in10"), want=[0.40, 0.75])
    p3 = {"E6": ("PINNED", False), "E5L": ("PINNED", True), "E5W": ("PINNED", True), "E4W": ("NOT PINNED", True),
          "H6": ("NOT PINNED", True), "T50W": ("NOT PINNED", True), "T57W": ("NOT PINNED", True),
          "E4L": ("UNDECIDABLE", True), "B5L": ("UNDECIDABLE", True), "T50L": ("UNDECIDABLE", True),
          "T57L": ("UNDECIDABLE", True), "B5W": ("UNDECIDABLE", False), "T50H": ("UNDECIDABLE", False)}
    for a, (w, cf) in p3.items():
        g = ver["V1"][f"{a}|spread|0.03|25%"]
        rec(f"P3 V1 25% {a}", g == w, cf=cf, got=g, want=w)
        g = ver["V1"][f"{a}|spread|0.03|10%"]
        rec(f"P3 V1 10% {a}", g in ("NOT PINNED", "UNDECIDABLE"), got=g, want="NOT PINNED or UNDECIDABLE")
    for a in LONG:
        share = k1(a, "0.03", "tent").get("n", 0) / float(res["stands"])
        rec(f"P3 tent pass share {a} at 0.03", inr(share, 0.02, 0.31), got=round(share, 3), want=[0.02, 0.31])
    # P4
    for a in ARMS:
        for sg in ("0.01", "0.03"):
            g = ver["V2"][f"{a}|spread|{sg}"]
            if g != "UNDECIDABLE":
                rec(f"P4 V2 {a} {sg}", g == "drawing-dependent", got=g, want="drawing-dependent")
            g = ver["V1n"][f"{a}|spread|{sg}|25%"]
            if g != "UNDECIDABLE":
                rec(f"P4 V1n 25% {a} {sg}", g == "NOT PINNED", got=g, want="NOT PINNED")
    rng4 = {("tent", "sector"): (0.30, 0.60), ("tent", "sweep"): (-0.80, -0.62), ("sector", "tent"): (-0.15, 0.10),
            ("sector", "sweep"): (-1.02, -0.85), ("sweep", "tent"): (0.53, 0.75), ("sweep", "sector"): (0.68, 0.88)}
    for a in LONG:
        for (x, y), (lo, hi) in rng4.items():
            s = t2[f"{a}|spread|0.01|{x}>{y}"]
            rec(f"P4 median {a} {x}>{y}", inr(s.get("med"), lo, hi), got=s.get("med"), want=[lo, hi])
        s = t2[f"{a}|spread|0.01|sector>tent"]
        rec(f"P4 median |.| {a} sector>tent", inr(s.get("med_abs"), 0.17, 0.30), cf=True, got=s.get("med_abs"),
            want=[0.17, 0.30])
        for x, (lo, hi) in (("tent", (0.70, 0.90)), ("sector", (0.95, 1.0)), ("sweep", (0.72, 0.92))):
            s = t2n[f"{a}|spread|0.01|{x}"]
            rec(f"P4 named-drawing pace within 25% {a} {x}", inr(s.get("in25"), lo, hi), got=s.get("in25"),
                want=[lo, hi])
    # P5
    def wrong(a, sg, est, N, x, pop="spread"):
        nm, wr = t3[f"{a}|{pop}|{sg}|{est}|{N}"][x]
        return (wr / nm) if nm else None
    for a in LONG:
        for est in ("KS", "KF"):
            for x, (lo, hi) in (("tent", (0.14, 0.30)), ("sector", (0.0, 0.05)), ("sweep", (0.09, 0.19))):
                v = wrong(a, "0.01", est, 1, x)
                rec(f"P5 N1 {est} {a} {x}", inr(v, lo, hi), got=v, want=[lo, hi])
            rec(f"P5 V3 N1 {est} {a}", ver["V3"][f"{a}|spread|0.01|{est}|1"] == "costs",
                got=ver["V3"][f"{a}|spread|0.01|{est}|1"], want="costs")
        for x in D:
            v = wrong(a, "0.01", "KN", 1, x)
            rec(f"P5 N1 KN {a} {x}", inr(v, 0.0, 0.08), got=v, want=[0, 0.08])
        v = wrong(a, "0.01", "RT", 1, "tent")
        rec(f"P5 N1 RT {a} tent (\"route only 17-35%\", read as the tent)", inr(v, 0.17, 0.35), got=v, want=[0.17, 0.35])
        for N in (10, 20, 40):
            for est in ("KS", "KF", "KN"):
                for x in D:
                    v = wrong(a, "0.01", est, N, x)
                    rec(f"P5 N{N} {est} {a} {x} 0-5%", inr(v, 0.0, 0.05), got=v, want=[0, 0.05])
            for est in ("KS", "KF"):
                g = ver["V3"][f"{a}|spread|0.01|{est}|{N}"]
                if g == "UNDECIDABLE":
                    rec(f"P5 V3 N{N} {est} {a}", None)
                    continue
                rec(f"P5 V3 N{N} {est} {a}", g == "costs nothing", cf=(N == 10 and a in ("E4L", "T50L", "T57L")),
                    got=g, want="costs nothing")
        v = wrong(a, "0.01", "PL", 10, "tent")
        rec(f"P5 N10 PL {a} tent 0-12%", inr(v, 0.0, 0.12), got=v, want=[0, 0.12])
        for est in ("KS", "KF"):
            v = wrong(a, "0.03", est, 1, "tent")
            rec(f"P5 0.03 N1 {est} {a} tent", inr(v, 0.40, 0.80), got=v, want=[0.40, 0.80])
        v = wrong(a, "0.03", "KN", 1, "tent")
        rec(f"P5 0.03 N1 KN {a} tent", inr(v, 0.0, 0.35), got=v, want=[0, 0.35])
    for N in (10, 20):
        dec = [a for a in LONG if ver["V3"][f"{a}|spread|0.03|KS|{N}"] != "UNDECIDABLE"]
        nc = sum(1 for a in dec if ver["V3"][f"{a}|spread|0.03|KS|{N}"] == "costs")
        rec(f"P5 0.03 N{N}: 'costs' for most decided long arms (KS)", nc * 2 > len(dec) if dec else None,
            got=f"{nc} of {len(dec)}", want="more than half")
    for a in ("E4W", "E5W", "E6", "T50W"):
        g = ver["V3"][f"{a}|spread|0.03|KS|40"]
        rec(f"P5 0.03 N40 V3 KS {a}", g == "costs nothing", cf=True, got=g, want="costs nothing")
    # P6
    for a in LONG:
        for N in (10, 20):
            for x in D:
                s = t4[f"{a}|common|0.01|{N}|{x}"]
                rec(f"P6 common pooled within 10% {a} N{N} {x}", inr(s.get("in10"), 0.95, 1.0), got=s.get("in10"),
                    want=[0.95, 1.0])
        for tol in ("10%", "25%"):
            g = ver["V4"][f"{a}|common|0.01|10|{tol}"]
            rec(f"P6 V4 common N10 {tol} {a}", g == "PINNED", got=g, want="PINNED")
            for N in (20, 40):
                g = ver["V4"][f"{a}|common|0.01|{N}|{tol}"]
                if a in ("E4L", "E5L", "B5L", "T50L", "T57L"):
                    rec(f"P6 V4 common N{N} {tol} {a}", g in ("PINNED", "UNDECIDABLE"), cf=True, got=g,
                        want="PINNED or UNDECIDABLE")
                else:
                    rec(f"P6 V4 common N{N} {tol} {a}", g == "PINNED", got=g, want="PINNED")
        for pop in ("spread", "common"):
            for N in (10, 20, 40):
                for x in D:
                    for y in D:
                        if y == x:
                            continue
                        s = t4w.get(f"{a}|{pop}|0.01|{N}|{x}>{y}", {})
                        lo, hi = (0.0, 0.30) if "sweep" not in (x, y) else (0.4, 1.1)
                        rec(f"P6 pooled wrong-drawing |.| {a} {pop} N{N} {x}>{y}", inr(s.get("med_abs"), lo, hi),
                            got=s.get("med_abs"), want=[lo, hi])
        for N in (10, 20, 40):
            for x in D:
                s = t4[f"{a}|spread|0.01|{N}|{x}"]
                rec(f"P6 spread pooled within 25% of the mean {a} N{N} {x}", inr(s.get("in25"), 0.90, 1.0),
                    got=s.get("in25"), want=[0.90, 1.0])
                w = t4wr[f"{a}|spread|0.01|{N}|{x}"]
                lo, hi = (0.40, 0.90) if x == "tent" else (0.28, 0.55)
                rec(f"P6 spread writer within 25% of the pooled pace {a} N{N} {x}", inr(w.get("in25"), lo, hi),
                    got=w.get("in25"), want=[lo, hi])
    for a in SHORT:
        for N in (10, 20, 40):
            g = ver["V4"][f"{a}|common|0.01|{N}|25%"]
            rec(f"P6 V4 common N{N} 25% {a}", g == "UNDECIDABLE", got=g, want="UNDECIDABLE")
    # P7
    v5 = ver["V5"]
    n1 = sum(1 for a in LONG if v5[f"{a}|common|0.01|25%"]["first_pinned_N"] == 1)
    rec("P7 common 25%: pinned at N 1 on most long arms", n1 * 2 > len(LONG), got=f"{n1} of {len(LONG)}",
        want="more than half")
    for a in LONG:
        f10 = v5[f"{a}|common|0.01|10%"]["first_pinned_N"]
        rec(f"P7 common 10% pinned by N 10 {a}", f10 in (1, 10), got=f10, want="1 or 10")
        w = v5[f"{a}|common|0.01|25%"]["worst"]
        rec(f"P7 common K* < 20 {a}", (w < 20) if isinstance(w, (int, float)) else None,
            cf=ver["V4"][f"{a}|common|0.01|40|25%"] == "UNDECIDABLE", got=w, want="< 20")
        f25 = v5[f"{a}|spread|0.01|25%"]["first_pinned_N"]
        rec(f"P7 spread 25% pinned at N 1 {a}", f25 == 1, got=f25, want=1)
    h = sum(1 for a in LONG if v5[f"{a}|spread|0.01|10%"]["first_pinned_N"] == 1)
    rec("P7 spread 10% at N 1 on about half the long arms (4-8 of 11)", 4 <= h <= 8, got=h, want=[4, 8])
    # P8
    cls = ver["item39"]["classes"]
    for c, want, cf in (("E4", "Md", False), ("E5", "Md", False), ("E6", "Md", False), ("H6", "Md", True),
                        ("B5", "not", False), ("T50", "not", False), ("T57", "MPd", False)):
        rec(f"P8 class {c}", cls[c].split(" ")[0] == want, cf=cf, got=cls[c], want=want)
    ov = ver["item39"]["overall"]
    rec("P8 overall NOT SUPPORTED", ov.startswith("NOT SUPPORTED"), got=ov, want="NOT SUPPORTED")
    rec("P8 reasons {Md, MPd, not}", ov == "NOT SUPPORTED (MPd, Md, not)", cf=True, got=ov, want="(MPd, Md, not)")
    # W1
    for x in D:
        v = [k1(a, "0.01", x).get("in25") for a in ("E4W", "E5W", "E6", "T50W")]
        rec(f"W1 {x}: E4W, E5W, E6, T50W within 5 points at 25%", max(v) - min(v) <= 0.05 + 1e-9, got=v,
            want="spread <= 0.05")
    # W2: passing and kept are scored in P2 above.

    print("score89 (tracker #89): predictions against", res_path)
    print(json.dumps(OUT, sort_keys=True))
    print(f"\nMISSED, not marked coin flip ({len(MISSES)}):")
    for m in MISSES:
        print("  " + m)
    print(f"\nMISSED, marked coin flip ({len(CF_MISSES)}):")
    for m in CF_MISSES:
        print("  " + m)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
