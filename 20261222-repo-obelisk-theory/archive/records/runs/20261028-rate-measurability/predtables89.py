# SPDX-License-Identifier: MIT
"""Mechanical prediction ranges for tracker #89 from planning (plan89.json, keys pp89, 400 stands).

Run record: records/runs/20261028-rate-measurability/. Owner quintus-prime. tracker #89. Written BEFORE the run and
committed with predictions.md. No range is tuned by hand; predictions.md §2 states the hand-written ones apart.

RULES (declared):
  verdicts are RECOMPUTED from plan89.json's tallies with rate89.py's frozen verdict functions (imported unchanged),
    so the post-planning edits to the verdicts (V1n added, V4's floor 15) apply; the common population is read at
    0.01 only, as the run reads it.
  shares (share within 10% / 25%, wrong share among named): planning value p on n_plan; the run has twice the
    stands and groups (800 against 400), n_run = 2 n_plan; range p +- max(0.04, 3 sqrt(p' (1 - p') (1/n_plan +
    1/n_run))), p' = min(max(p, 0.02), 0.98), clipped to [0, 1].
  medians of log ratios: planning median m with spread s = 1.4826 MAD on n_plan; range m +- max(0.03, 3 x 1.2533 s
    sqrt(1/n_plan + 1/n_run)).
  verdicts: the recomputed planning verdict, marked COIN FLIP when a stratum that decides it lies within two
    planning standard errors of its line (V1, V1n, V4: any truth's share within 2 SE of 90%; V2: "drawing-dependent"
    unless some pair exceeds ln 1.25 by 2 SE, "drawing-free" unless every pair is 2 SE below ln 1.10, "partly" if any
    pair is within 2 SE of either line; V3: any truth's difference within 2 SE of 5 points). UNDECIDABLE for lack of
    stands is predicted FIRM when 2 x the smallest planning count is below 30 (V1, V2) and a coin flip otherwise.
    V4 is predicted from the planning shares whatever planning's own verdict (planning has 10 groups at N 40, below
    the floor of 15): firm UNDECIDABLE when 2 x the smallest planning group count is below 10; "X or UNDECIDABLE"
    (a coin flip) below 20; the shares' verdict otherwise. A coin flip scores as held either way.
Usage: /usr/bin/python3 -I predtables89.py plan89.json > predtables-output.txt   (also writes predtables89.json)
"""
import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rate89 as R  # noqa: E402  (verdict functions, unchanged)

LN10, LN25 = math.log(1.10), math.log(1.25)
D = ("tent", "sector", "sweep")
SIG = ("0.01", "0.03")


def share_rng(p, n, scale=2.0):
    if not n:
        return None
    q = min(max(p, 0.02), 0.98)
    h = max(0.04, 3.0 * math.sqrt(q * (1 - q) * (1.0 / n + 1.0 / (scale * n))))
    return [max(0.0, p - h), min(1.0, p + h)]


def med_rng(m, mad, n, scale=2.0):
    if not n:
        return None
    s = 1.4826 * mad
    h = max(0.03, 3.0 * 1.2533 * s * math.sqrt(1.0 / n + 1.0 / (scale * n)))
    return [m - h, m + h]


def near_share(p, n, line=0.90):
    if not n:
        return True
    se = math.sqrt(max(p * (1 - p), 0.01 * 0.99) / n)
    return abs(p - line) <= 2.0 * se


def main(path):
    plan = json.load(open(path))
    tab = plan["tallies"]
    ver = R.verdicts(tab, True)
    arms = list(R.ARM_ORDER)
    out = {"t1": {}, "t2": {}, "t3": {}, "t4": {}, "V1": {}, "V1n": {}, "V2": {}, "V3": {}, "V4": {}, "item39": {}}
    for a in arms:
        for pop in R.POPS:
            for sg in [repr(v) for v in R.POP_SIGMAS[pop]]:
                for x in D:
                    s = tab["t1"][f"{a}|{pop}|{sg}|KF|pass|{x}"]
                    sk = tab["t1"][f"{a}|{pop}|{sg}|KS|pass|{x}"]
                    if s.get("n"):
                        out["t1"][f"{a}|{pop}|{sg}|KF|{x}"] = {"in10": share_rng(s["in10"], s["n"]),
                                                              "in25": share_rng(s["in25"], s["n"]),
                                                              "med": med_rng(s["med"], s["mad"], s["n"])}
                        out["t1"][f"{a}|{pop}|{sg}|KS|{x}"] = {"in25": share_rng(sk["in25"], sk["n"])}
                for tol in ("10%", "25%"):
                    key = "in10" if tol == "10%" else "in25"
                    for vk, src in (("V1", lambda x: tab["t1"][f"{a}|{pop}|{sg}|KF|pass|{x}"]),
                                    ("V1n", lambda x: tab["t2named"][f"{a}|{pop}|{sg}|{x}"])):
                        v = ver[vk][f"{a}|{pop}|{sg}|{tol}"]
                        nmin = min(src(x).get("n", 0) for x in D)
                        if v == "UNDECIDABLE":
                            cf = 2.0 * nmin >= 30          # firm UNDECIDABLE only when the run cannot reach 50
                        else:
                            cf = any(near_share(src(x).get(key, 0.0), src(x).get("n", 0)) for x in D)
                        out[vk][f"{a}|{pop}|{sg}|{tol}"] = {"verdict": v, "coin_flip": cf}
                above25, below10, near = False, True, False
                nmin = min(tab["t2"][f"{a}|{pop}|{sg}|{x}>{y}"].get("n", 0) for x in D for y in D if y != x)
                for x in D:
                    for y in D:
                        if y == x:
                            continue
                        s = tab["t2"][f"{a}|{pop}|{sg}|{x}>{y}"]
                        if not s.get("n"):
                            continue
                        out["t2"][f"{a}|{pop}|{sg}|{x}>{y}"] = {
                            "med": med_rng(s["med"], s["mad"], s["n"]),
                            "med_abs": med_rng(s["med_abs"], s["mad"], s["n"])}
                        se = 1.2533 * 1.4826 * s["mad"] / math.sqrt(s["n"])
                        above25 = above25 or s["med_abs"] > LN25 + 2.0 * se
                        below10 = below10 and s["med_abs"] < LN10 - 2.0 * se
                        near = near or min(abs(s["med_abs"] - LN10), abs(s["med_abs"] - LN25)) <= 2.0 * se
                v = ver["V2"][f"{a}|{pop}|{sg}"]
                if v == "UNDECIDABLE":
                    cf2 = 2.0 * nmin >= 30
                elif v == "drawing-dependent":
                    cf2 = not above25
                elif v == "drawing-free":
                    cf2 = not below10
                else:
                    cf2 = near
                out["V2"][f"{a}|{pop}|{sg}"] = {"verdict": v, "coin_flip": cf2}
                for N in ("1", "10", "20", "40"):
                    ests = ("KS", "KF", "KN", "RT") + (("PL",) if N != "1" else ())
                    for est in ests:
                        t = tab["t3"][f"{a}|{pop}|{sg}|{est}|{N}"]
                        for x in D:
                            nm, wr = t[x]
                            if nm:
                                out["t3"][f"{a}|{pop}|{sg}|{est}|{N}|{x}"] = share_rng(wr / nm, nm)
                    kn = tab["t3"][f"{a}|{pop}|{sg}|KN|{N}"]
                    for est in ("KS", "KF") + (("PL",) if N != "1" else ()):
                        t = tab["t3"][f"{a}|{pop}|{sg}|{est}|{N}"]
                        v = ver["V3"][f"{a}|{pop}|{sg}|{est}|{N}"]
                        cf = v == "UNDECIDABLE"
                        for x in D:
                            nm, wr = t[x]
                            if not nm:
                                cf = True
                                continue
                            d = wr / nm - kn[x][1] / max(kn[x][0], 1)
                            se = math.sqrt(max((wr / nm) * (1 - wr / nm), 0.01) / nm) * 1.4142
                            if abs(d - 0.05) <= 2.0 * se:
                                cf = True
                        out["V3"][f"{a}|{pop}|{sg}|{est}|{N}"] = {"verdict": v, "coin_flip": cf}
                for N in ("10", "20", "40"):
                    for x in D:
                        s = tab["t4"][f"{a}|{pop}|{sg}|{N}|{x}"]
                        if s.get("n"):
                            out["t4"][f"{a}|{pop}|{sg}|{N}|{x}"] = {"in10": share_rng(s["in10"], s["n"]),
                                                                    "in25": share_rng(s["in25"], s["n"]),
                                                                    "med": med_rng(s["med"], s["mad"], s["n"])}
                    for tol in ("10%", "25%"):
                        v = ver["V4"][f"{a}|{pop}|{sg}|{N}|{tol}"]
                        key = "in10" if tol == "10%" else "in25"
                        ss = [tab["t4"][f"{a}|{pop}|{sg}|{N}|{x}"] for x in D]
                        gmin = min(z.get("n", 0) for z in ss)
                        would = "PINNED" if gmin and all(z[key] >= 0.90 for z in ss) else "NOT PINNED"
                        near = any(near_share(z.get(key, 0.0), z.get("n", 0)) for z in ss)
                        if 2.0 * gmin < 10:
                            pv, cf = "UNDECIDABLE", False
                        elif 2.0 * gmin < 20:
                            pv, cf = would + " or UNDECIDABLE", True
                        else:
                            pv, cf = would, near
                        out["V4"][f"{a}|{pop}|{sg}|{N}|{tol}"] = {"verdict": pv, "coin_flip": cf, "planning": v}
    out["item39"] = ver["item39"]
    out["tracker"] = "#89"
    out["source"] = os.path.basename(path)
    out["V5"] = ver["V5"]
    json.dump(out, open(os.path.join(os.getcwd(), "predtables89.json"), "w"), indent=1, sort_keys=True)
    # printed summary
    print("predtables89 (tracker #89): ranges from", path)
    for k in ("V1", "V1n", "V2", "V4"):
        n_cf = sum(1 for v in out[k].values() if v["coin_flip"])
        print(f"{k}: {len(out[k])} verdicts, {n_cf} coin flips")
        for kk, v in out[k].items():
            print(f"  {k} {kk}: {v['verdict']}{' (COIN FLIP)' if v['coin_flip'] else ''}")
    n_cf = sum(1 for v in out["V3"].values() if v["coin_flip"])
    print(f"V3: {len(out['V3'])} verdicts, {n_cf} coin flips")
    for kk, v in out["V3"].items():
        print(f"  V3 {kk}: {v['verdict']}{' (COIN FLIP)' if v['coin_flip'] else ''}")
    print("item 39:", json.dumps(out["item39"], sort_keys=True))
    print("V5 (stand counts):")
    for kk, v in out["V5"].items():
        print(f"  V5 {kk}: {json.dumps(v, sort_keys=True)}")
    for k in ("t1", "t2", "t3", "t4"):
        print(f"{k}: {len(out[k])} ranges")
        for kk, v in out[k].items():
            print(f"  {k} {kk}: {json.dumps(v)}")


if __name__ == "__main__":
    main(sys.argv[1])
