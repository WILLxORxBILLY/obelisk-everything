# SPDX-License-Identifier: MIT
"""Apply predictions.md's criteria (tracker #77) to results77.json. Written BEFORE the run, with predictions.md.

It computes nothing about the world: every expected value comes from anchors77.py's closed forms (the same functions
that printed closed-output.txt) and every measured value from results77.json.
Usage: /usr/bin/python3 check77.py [results77.json]
"""
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.dont_write_bytecode = True
import anchors77 as A  # noqa: E402

PATH = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "results77.json")
J = json.load(open(PATH))
RES = J["results"]
PL = A.placements()
PLACE = {dn: A.Place(PL, dn) for dn in ("S0", "S1", "S2", "S3", "S4", "C1")}
DISTS = ("S0", "S1", "S2", "S3", "S4")
VERDICTS = []


def key(arm, reader, par, dist, layout, m, k):
    return A.cell_key(dict(arm=arm, reader=reader, par=par, dist=dist, layout=layout, m=m, k=k))


def get(*a):
    return RES.get(key(*a))


def verdict(name, fails, n, note=""):
    v = "held" if not fails else "MISSED"
    VERDICTS.append((name, v))
    print(f"{name}: {v} ({n - len(fails)} of {n} checks pass){' ' + note if note else ''}")
    for f in fails[:25]:
        print("   - " + f)
    if len(fails) > 25:
        print(f"   ... {len(fails) - 25} more")


def main():
    print(f"check77 (tracker #77) on {PATH}; interpretable {J['interpretable']}; status {json.dumps(J['status'])}")
    # P0
    fails = [f"gate {g} failed" for g, ok in J["gates"].items() if not ok]
    verdict("P0 gates", fails, 2)
    # P1
    fails, n = [], 0
    for s in A.SIGMAS:
        for lay in ("wide", "narrow"):
            for m in A.MS:
                for k in A.KS:
                    for dn in DISTS:
                        r = get("main", "G", s, dn, lay, m, k)
                        if r is None:
                            fails.append(f"missing G{s} {dn} {lay} m{m} k{k}")
                            continue
                        p95c, sd = A.closed_p95(s, A.FACTOR[dn], lay, m, k)
                        meas = r["p95_absrho"]
                        n += 3
                        tag = f"G{s} {dn} {lay} m{m} k{k}: P95 {meas:.4f} closed {p95c:.4f} (sd {sd:.4f})"
                        if sd <= 0.05:
                            if abs(meas / p95c - 1.0) > 0.10:
                                fails.append(tag + " outside +-10%")
                        elif sd <= 0.15:
                            if not 0.9 <= meas / p95c <= 1.5:
                                fails.append(tag + " outside 0.9-1.5x")
                        elif meas < 0.25:
                            fails.append(tag + " below 0.25")
                        tol = 0.005 if sd <= 0.05 else 0.03
                        if abs(r["rho_med"] - 1.0) > tol:
                            fails.append(f"G{s} {dn} {lay} m{m} k{k}: median rho {r['rho_med']:.4f} beyond +-{tol}")
                        if r["fails"] > 0.001 * r["reps"]:
                            fails.append(f"G{s} {dn} {lay} m{m} k{k}: {r['fails']} failed calibrations")
    verdict("P1 precision of G readers", fails, n)
    # P2
    fields = ("rho_med", "rho_lo", "rho_hi", "p95_absrho", "out3", "ed_med", "ed_p95abs", "eh_med", "eh_p95abs",
              "rmsd_med", "slope_d", "slope_h", "lof_d", "lof_h")
    fails, n = [], 0
    for s in A.SIGMAS:
        for lay in ("wide", "narrow"):
            for m in A.MS:
                for k in A.KS:
                    for a_, b_ in (("S3", "S1"), ("S4", "S2")):
                        ra, rb = get("main", "G", s, a_, lay, m, k), get("main", "G", s, b_, lay, m, k)
                        if ra is None or rb is None:
                            continue
                        for fld in fields:
                            if ra[fld] is None and rb[fld] is None:
                                continue
                            n += 1
                            if abs(ra[fld] - rb[fld]) > 1e-9:
                                fails.append(f"G{s} {lay} m{m} k{k} {a_} vs {b_} {fld}: {ra[fld]} vs {rb[fld]}")
    verdict("P2 the centre does not matter (G)", fails, n)
    # P3
    pred = {(0.01, "wide", m, k) for m in A.MS for k in A.KS}
    edge = {(0.01, "narrow", 5, 10)}
    meas = set()
    for s in A.SIGMAS:
        for lay in ("wide", "narrow"):
            for m in A.MS:
                for k in A.KS:
                    rs = [get("main", "G", s, dn, lay, m, k) for dn in ("S1", "S2", "S3", "S4")]
                    if all(r is not None and r["under3"] for r in rs):
                        meas.add((s, lay, m, k))
    fails = [f"under 3% but not predicted: {c}" for c in sorted(meas - pred - edge)]
    fails += [f"predicted under 3% but not: {c}" for c in sorted(pred - meas)]
    verdict("P3 under 3% cells (G)", fails, 2 * 4 * 9, note=f"measured under-3% cells: {sorted(meas)}")
    # P4
    fails, n = [], 0
    under = set()
    for j in A.JITTERS:
        for lay in ("wide", "narrow", "wideoff"):
            for m in A.MS:
                for k in A.KS:
                    for dn in DISTS:
                        r = get("main", "I", j, dn, lay, m, k)
                        if r is None:
                            fails.append(f"missing I{j} {dn} {lay} m{m} k{k}")
                            continue
                        ebd, ebh = A.closed_int_slopes(j, dn, lay, m)
                        hs, ds = A.anchor_positions(lay, m)
                        sig = A.Q * math.sqrt(j * j + 1.0 / 12.0)   # per-read sd bound (steps of 0.1)
                        for nm, meas, exp, sxx_ in (("b_d", r["bd_mean"], ebd, A.sxx(ds)), ("b_h", r["bh_mean"], ebh, A.sxx(hs))):
                            tol = max(0.001, 4.0 * sig / math.sqrt(k * sxx_) / math.sqrt(r["ok"]))
                            n += 1
                            if abs(meas - exp) > tol:
                                fails.append(f"I{j} {dn} {lay} m{m} k{k}: mean {nm} {meas:.4f} vs exact {exp:.4f} (+-{tol:.4f})")
                        if j == 0.5:
                            n += 1
                            if r["p95_absrho"] < 0.05:
                                fails.append(f"I0.5 {dn} {lay} m{m} k{k}: P95 {r['p95_absrho']:.4f} < 0.05")
                    rs = [get("main", "I", j, dn, lay, m, k) for dn in ("S1", "S2", "S3", "S4")]
                    if all(r is not None and r["under3"] for r in rs):
                        under.add((j, lay, m, k))
        if j == 0.1:
            for lay in ("wide", "narrow", "wideoff"):
                for m in A.MS:
                    for dn in ("S1", "S2", "S3", "S4"):
                        fm = A.closed_int_rho(j, dn, lay, m, PLACE[dn])
                        r3, r10 = get("main", "I", j, dn, lay, m, 3), get("main", "I", j, dn, lay, m, 10)
                        if abs(fm - 1.0) >= 0.02 and r3 and r10:
                            n += 1
                            if r10["p95_absrho"] < 0.8 * r3["p95_absrho"]:
                                fails.append(f"I0.1 {dn} {lay} m{m}: P95 k10 {r10['p95_absrho']:.4f} < 0.8 x k3 {r3['p95_absrho']:.4f}")
    for c in sorted(under):
        n += 1
        if c[0] == 0.5 or not (c[1] == "wideoff" and c[2] in (2, 3)):
            fails.append(f"under 3% not allowed: I{c}")
    pairs = worse = 0
    for j in A.JITTERS:
        for m in A.MS:
            for k in A.KS:
                for dn in DISTS:
                    rw, rn = get("main", "I", j, dn, "wide", m, k), get("main", "I", j, dn, "narrow", m, k)
                    if rw and rn:
                        pairs += 1
                        worse += rn["p95_absrho"] >= rw["p95_absrho"]
    n += 1
    if pairs == 0 or worse < 0.8 * pairs:
        fails.append(f"narrow worse than wide in {worse} of {pairs} pairs (< 80%)")
    verdict("P4 step readers", fails, n, note=f"I under-3% cells: {sorted(under)}; narrow >= wide in {worse}/{pairs}")
    # P5
    fails, n = [], 0
    for rk, par in [("G", s) for s in A.SIGMAS] + [("I", j) for j in A.JITTERS]:
        for k in A.KS:
            for dn in DISTS:
                r = get("m1", rk, par, dn, "wide", 1, k)
                if r is None:
                    fails.append(f"missing m1 {rk}{par} {dn} k{k}")
                    continue
                f = A.FACTOR[dn]
                n += 3
                if max(abs(r["rho_lo"] - f), abs(r["rho_hi"] - f), abs(r["rho_med"] - f)) > 1e-12:
                    fails.append(f"m1 {rk}{par} {dn} k{k}: rho not exactly {f}")
                if abs(r["out3"] - (0.0 if dn == "S0" else 1.0)) > 1e-12:
                    fails.append(f"m1 {rk}{par} {dn} k{k}: out3 {r['out3']}")
                P = PLACE[dn]
                g, _ = A.dist_fn(dn)
                if rk == "G":
                    exp = (P.Eg - g(0.0)) - P.Ed
                    tol = 0.005 if (par == 0.10 and k == 3) else 0.002
                    if abs(r["ed_med"] - exp) > tol:
                        fails.append(f"m1 {rk}{par} {dn} k{k}: median e_d {r['ed_med']:+.4f} vs {exp:+.4f} (+-{tol})")
                else:
                    exp = P.Eg - A.exp_int_read(g(0.0), par, None) - P.Ed
                    if abs(r["ed_mean"] - exp) > 0.002:
                        fails.append(f"m1 {rk}{par} {dn} k{k}: mean e_d {r['ed_mean']:+.4f} vs {exp:+.4f} (+-0.002)")
    verdict("P5 the 1787 anchor alone", fails, n)
    # P6
    fails, n = [], 0
    for s in (0.01, 0.05):
        for m in A.MS:
            mr, refs, out0, _dev = A.closed_c1("wide", m, PL)
            for k in A.KS:
                r = get("C1", "G", s, "C1", "wide", m, k)
                if r is None:
                    fails.append(f"missing C1 G{s} m{m} k{k}")
                    continue
                n += 4
                tag = f"C1 G{s} m{m} k{k}"
                if s == 0.01 and abs(r["out3"] - out0) > 0.05:
                    fails.append(f"{tag}: out3 {r['out3']:.3f} vs zero-noise {out0:.3f}")
                if s == 0.05 and r["out3"] < 0.4:
                    fails.append(f"{tag}: out3 {r['out3']:.3f} < 0.4")
                if r["under3"]:
                    fails.append(f"{tag}: under 3%")
                if abs(r["ref_med"][0] - refs[0]) > 0.01 or abs(r["ref_med"][2] - refs[2]) > 0.01:
                    fails.append(f"{tag}: rho at d=0.05 {r['ref_med'][0]:.4f} (vs {refs[0]:.4f}), at 0.75 "
                                 f"{r['ref_med'][2]:.4f} (vs {refs[2]:.4f})")
                if m >= 3:
                    pw = A.closed_lof_power(s, m, k, PL)
                    if abs(r["lof_d"] - pw) > 0.03:
                        fails.append(f"{tag}: lack of fit {r['lof_d']:.3f} vs exact {pw:.3f}")
    verdict("P6 curved squeeze", fails, n)
    # P7
    fails, n = [], 0
    target = {"C3": ("S1", 0.9), "C4": ("S1", 0.9), "C5": ("S0", 1.1)}
    for arm, (dn, rt) in target.items():
        for s in (0.01, 0.05):
            for m in A.MS:
                for k in A.KS:
                    r = get(arm, "G", s, dn, "wide", m, k)
                    if r is None:
                        fails.append(f"missing {arm} G{s} m{m} k{k}")
                        continue
                    n += 3
                    tag = f"{arm} G{s} m{m} k{k}"
                    if abs(r["rho_med"] - rt) > 0.01:
                        fails.append(f"{tag}: median rho {r['rho_med']:.4f} vs {rt}")
                    if r["under3"]:
                        fails.append(f"{tag}: under 3%")
                    sd_ = r["slope_d"]
                    if arm == "C4" and not 0.005 <= sd_ <= 0.02:
                        fails.append(f"{tag}: slope test {sd_:.4f} outside 0.5-2%")
                    if arm == "C3" and sd_ > 0.08:
                        fails.append(f"{tag}: slope test {sd_:.4f} > 8%")
                    if arm == "C5":
                        hs, ds = A.anchor_positions("wide", m)
                        td = [x if x == 0.0 else A.C5_F * x for x in ds]
                        pw = A.power_t((1.0 - 1.0 / A.C5_F) / (s / math.sqrt(k * A.sxx(td))), m * k - 2)
                        if abs(sd_ - pw) > 0.03:
                            fails.append(f"{tag}: slope test {sd_:.4f} vs exact {pw:.4f}")
    verdict("P7 bias shared with the anchors", fails, n)
    # P8
    fails, n = [], 0
    for s in A.SIGMAS:
        for lay in ("wide", "narrow"):
            for m in A.MS:
                for k in A.KS:
                    r = get("main", "G", s, "S1", lay, m, k)
                    if r is None:
                        continue
                    pw = A.closed_slope_power(s, 0.1, lay, m, k)
                    n += 1
                    if abs(r["slope_d"] - pw) > 0.03:
                        fails.append(f"G{s} S1 {lay} m{m} k{k}: slope_d {r['slope_d']:.4f} vs exact {pw:.4f}")
                    r0 = get("main", "G", s, "S0", lay, m, k)
                    n += 1
                    if not 0.005 <= r0["slope_d"] <= 0.02:
                        fails.append(f"G{s} S0 {lay} m{m} k{k}: slope_d {r0['slope_d']:.4f} outside 0.5-2%")
                    for dn in DISTS:
                        rr = get("main", "G", s, dn, lay, m, k)
                        n += 1
                        if not 0.005 <= rr["slope_h"] <= 0.02:
                            fails.append(f"G{s} {dn} {lay} m{m} k{k}: slope_h {rr['slope_h']:.4f} outside 0.5-2%")
    verdict("P8 what the anchors show", fails, n)
    # P9
    fails, n = [], 0
    P1 = PLACE["S1"]
    for s in A.SIGMAS:
        for lay in ("wide", "narrow"):
            for m in A.MS:
                for k in A.KS:
                    r = get("main", "G", s, "S1", lay, m, k)
                    if r is None:
                        continue
                    for coord, f, xm, p95, med in (("d", 0.9, P1.Ed, r["ed_p95abs"], r["ed_med"]),
                                                   ("h", 1.0, P1.Eh, r["eh_p95abs"], r["eh_med"])):
                        sd = A.closed_shift_sd(s, f, lay, m, k, xm, coord)
                        if sd > 0.05:
                            continue
                        n += 2
                        if abs(p95 / (1.96 * sd) - 1.0) > 0.15:
                            fails.append(f"G{s} {lay} m{m} k{k} e_{coord}: P95 {p95:.4f} vs {1.96 * sd:.4f}")
                        if abs(med) > 0.003:
                            fails.append(f"G{s} {lay} m{m} k{k} e_{coord}: median {med:+.4f}")
    verdict("P9 leftover shift (G, S1)", fails, n)
    # P10
    fails = []
    if not 180.0 <= J["wall_s"] <= 720.0:
        fails.append(f"wall {J['wall_s']:.0f} s outside 3-12 min")
    if any(not v.startswith("complete") for v in J["status"].values()):
        fails.append("a stage was cut")
    verdict("P10 runtime", fails, 2)
    print("SUMMARY " + "; ".join(f"{a} {b}" for a, b in VERDICTS))


if __name__ == "__main__":
    main()
