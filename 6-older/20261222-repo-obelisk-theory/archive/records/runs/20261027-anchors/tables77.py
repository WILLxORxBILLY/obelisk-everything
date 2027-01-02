# SPDX-License-Identifier: MIT
"""Post-hoc table printer for tracker #77 (written AFTER the run; arranges results77.json, computes nothing new)."""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, HERE)
import anchors77 as A  # noqa: E402
R = json.load(open(os.path.join(HERE, "results77.json")))["results"]


def g(arm, rd, par, dn, lay, m, k):
    return R[A.cell_key(dict(arm=arm, reader=rd, par=par, dist=dn, layout=lay, m=m, k=k))]


print("T1 main G: worst over S1-S4 of P95|rho-1| (S0 in brackets); under3 = all four; slope_d power S1; P95|e_d| S1")
for s in A.SIGMAS:
    for lay in ("wide", "narrow"):
        for m in A.MS:
            row = []
            for k in A.KS:
                rs = [g("main", "G", s, d, lay, m, k) for d in ("S1", "S2", "S3", "S4")]
                w = max(r["p95_absrho"] for r in rs)
                u = all(r["under3"] for r in rs)
                r0 = g("main", "G", s, "S0", lay, m, k)
                row.append(f"k{k}({k*m}c) {w:.3f}[{r0['p95_absrho']:.3f}]{'*' if u else ' '} sl {rs[0]['slope_d']:.2f} ed {rs[0]['ed_p95abs']:.3f}")
            print(f"  G{s} {lay:6s} m{m}: " + " | ".join(row))
print("T2 main I: mean rho (S0 S1 S2 S3 S4) at k10; worst P95 over S1-S4 at k3/k10")
for j in A.JITTERS:
    for lay in ("wide", "narrow", "wideoff"):
        for m in A.MS:
            rs10 = [g("main", "I", j, d, lay, m, 10) for d in ("S0", "S1", "S2", "S3", "S4")]
            w3 = max(g("main", "I", j, d, lay, m, 3)["p95_absrho"] for d in ("S1", "S2", "S3", "S4"))
            w10 = max(r["p95_absrho"] for r in rs10[1:])
            print(f"  I{j} {lay:7s} m{m}: rho_mean " + " ".join(f"{r['rho_mean']:.3f}" for r in rs10)
                  + f" | med " + " ".join(f"{r['rho_med']:.3f}" for r in rs10) + f" | worst P95 k3 {w3:.3f} k10 {w10:.3f}")
print("T3 m1 (1787 anchor alone): rho, mean e_d, median e_d per distortion, k = 3 / 10")
for rk, par in [("G", s) for s in A.SIGMAS] + [("I", j) for j in A.JITTERS]:
    parts = []
    for d in ("S0", "S1", "S2", "S3", "S4"):
        a, b = g("m1", rk, par, d, "wide", 1, 3), g("m1", rk, par, d, "wide", 1, 10)
        parts.append(f"{d} rho {a['rho_med']:.2f} ed {a['ed_mean']:+.3f}/{b['ed_mean']:+.3f} (med {a['ed_med']:+.3f}/{b['ed_med']:+.3f})")
    print(f"  {rk}{par}: " + "; ".join(parts))
print("T4 C1 curved: out3, rho at d=0.05/0.2/0.75 (median), lack of fit, P95|rho_mean-1|")
for s in (0.01, 0.05):
    for m in A.MS:
        print(f"  G{s} m{m}: " + " | ".join(
            f"k{k} out3 {r['out3']:.3f} rho@ {'/'.join('%.3f' % v for v in r['ref_med'])} lof {r['lof_d'] if r['lof_d'] is None else round(r['lof_d'], 3)} mean {r['rho_med']:.3f}"
            for k in A.KS for r in [g("C1", "G", s, "C1", "wide", m, k)]))
print("T5 C3/C4/C5: median rho [2.5, 97.5], slope_d, at k3 / k10")
for arm, dn in (("C3", "S1"), ("C4", "S1"), ("C5", "S0")):
    for s in (0.01, 0.05):
        for m in A.MS:
            print(f"  {arm} G{s} m{m}: " + " | ".join(
                f"k{k} rho {r['rho_med']:.3f} [{r['rho_lo']:.3f},{r['rho_hi']:.3f}] slope {r['slope_d']:.3f}"
                for k in (3, 10) for r in [g(arm, "G", s, dn, "wide", m, k)]))
