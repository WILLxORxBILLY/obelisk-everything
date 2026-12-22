"""Trunk rebuild with both landings: final verification script (revised after independent review).
Candidate mathematics, agent-written scratch of 2026-11-14, unfiled, outside the repository.
Checks arithmetic only; checked numbers do not show that any model here is Will's theory.

Run from anywhere:  /Users/will/Developer/obelisk/package/.venv/bin/python -B trunk_rebuild_verify.py
It imports trunk_model.py from its own folder (an unchanged copy of the module confirmed by a blind
rebuild).  Deterministic: the only randomness is seeded.  Exit code 0 iff every check passes.
Constants transcribed from other rebuilds (the reviewer's blind rebuild, the orchestrator's mini
rebuild) and from the repository's run record are marked "transcribed" where they are used."""
import os, sys, math, time
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import numpy as np
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq
import trunk_model as tm

T0 = time.time()
RES = []


def check(cid, what, ok, nums, tol=None):
    s = "PASS" if ok else "FAIL"
    t = "" if tol is None else f", tol={tol}"
    print(f"[{cid}] {what}: {s} ({nums}{t})", flush=True)
    RES.append(bool(ok))


def neg(cid, claim, counter, ok):
    print(f"[{cid}-NEG] the claim '{claim}' is false; counterexample {counter}: "
          f"{'CONFIRMED' if ok else 'NOT CONFIRMED'}", flush=True)
    RES.append(bool(ok))


KAP, LAM = 1.0, 0.75
TOLG = 1e-6

# ================================================================ A. calibration (the gate)
pl2 = tm.places(2)
ex = []
for (i, j) in [(0, 0), (1, 0), (1, 1)]:
    tri = Fr(1) if j < i else Fr(1, 2)
    ex.append(tri * Fr(2 * i + 1, 2 * 2) / 4)
ratio = [x / ex[0] for x in ex]
fl = {(int(a), int(b)): w for a, b, w in zip(pl2["i"], pl2["j"], pl2["a"])}
check("A1", "trunk place weights on 2 bands are in ratio 1:6:3 (C-080 T7 volP_two), exact and float",
      ratio == [1, 6, 3] and abs(fl[(1, 0)] / fl[(0, 0)] - 6) < 1e-14 and abs(fl[(1, 1)] / fl[(0, 0)] - 3) < 1e-14,
      f"exact {ratio}, float {fl[(1,0)]/fl[(0,0)]:.15f}:{fl[(1,1)]/fl[(0,0)]:.15f}", "1e-14")

okf, okc, worst = True, True, 0.0
for n in range(1, 13):
    T = tm.Trunk(n, "two")
    for k in range(n):
        q = Fr(2 * k + 1, 2)
        feed_ex = (Fr(1, 2) * q * q + Fr(1, 2) * (n * n - q * q - Fr(1, 4)) / 2) / n ** 3
        s = Fr(0)
        for i in range(n):
            for j in range(i + 1):
                tri = Fr(1) if j < i else Fr(1, 2)
                vol = tri * Fr(2 * i + 1, 2 * n) / n ** 2
                cast = (Fr(1, 2) if i == k else 0) + (Fr(1, 2) if j == k else 0)
                s += vol * cast
        okf &= (s == feed_ex)
        c_ex = feed_ex / (Fr(2 * k + 1, 2 * n) / n)
        okc &= (c_ex == (q * q + n * n - Fr(1, 4)) / (4 * n * q))
        worst = max(worst, abs(T.feed[k] - float(feed_ex)) / float(feed_ex))
check("A2", "feed of every band = C-079 item 2 closed form (exact Fractions, n<=12) and model float",
      okf and worst < 1e-13, f"exact {okf}, worst float rel err {worst:.1e}", "1e-13")
cA = [tm.Trunk(n, "two").c for n in (6, 24, 96)]
check("A3", "per-unit-surface factor is exactly n/2 at the band next to A and 1/2 at the rim (C-079 surf_hearing_A/_rim)",
      okc and all(abs(c[0] - len(c) / 2) < 1e-12 * len(c) and abs(c[-1] - 0.5) < 1e-12 for c in cA),
      f"closed form exact {okc}; n=96: c0={cA[2][0]:.12f}, rim={cA[2][-1]:.12f}", "1e-12")

# transcribed: records/runs/20261113-reply-conservation/RESULTS.md line 86 (four decimals); C-079 gives two
rec4 = {1: 3.8284, 2: 3.4458, 3: 3.3664, 4: 3.3409, 6: 3.3249, 8: 3.3195, 12: 3.1333, 16: 2.9889, 24: 2.8119}
got = {}
for n in rec4:
    got[n], _ = tm.least_gain(n, 1.0, 1.0, "two", tol=TOLG)
dev = max(abs(got[n] - rec4[n]) for n in rec4)
check("A4", "the run record's nine least gains (kappa=lambda=1, two points; RESULTS.md line 86, four decimals) reproduced",
      dev < 5e-5 + TOLG, "; ".join(f"n={n}:{got[n]:.5f}" for n in rec4) + f"; max dev {dev:.1e}", "5e-5")
c079_2dec = {1: 3.83, 2: 3.45, 3: 3.37, 4: 3.34, 6: 3.32, 8: 3.32, 12: 3.13, 16: 2.99, 24: 2.81}
check("A4b", "the same nine values round to C-079's two-decimal list",
      all(abs(round(got[n], 2) - c079_2dec[n]) < 1e-9 for n in c079_2dec), "all nine equal at two decimals")
check("A5", "n=1: least gain is exactly 1+2sqrt(2 lam/kappa) (C-079 dens_one_sharp)",
      abs(got[1] - (1 + 2 * math.sqrt(2))) < 2e-9, f"{got[1]:.10f} vs {1+2*math.sqrt(2):.10f}", "2e-9")
e8, inf8 = tm.greatest_rest(8, 3.33, 1.0, 1.0, "two")
T8 = tm.Trunk(8, "two", 1.0, 1.0)
s8 = T8.rest_share(T8.arrivals(e8))
check("A6", "records' run log lit_shape.log n=8 gamma=3.33: max 1.9291, min 0.9258, band-0 share 0.8644",
      abs(e8.max() - 1.9291) < 6e-5 and abs(e8.min() - 0.9258) < 6e-5 and abs(s8[0] - 0.8644) < 6e-5,
      f"{e8.max():.4f}, {e8.min():.4f}, {s8[0]:.4f}", "6e-5")
g4, _ = tm.least_gain(4, 1.0, 1.0, "two", tol=1e-9)
# transcribed: records/runs/20261113-reply-conservation/least_gain.log line 5: "least gain 3.340895"
check("A7", "independent confirmation: two-point least gain on 4 bands, uptake 1, loss 1, to six decimals = 3.340895 (least_gain.log line 5)",
      abs(g4 - 3.340895) < 5e-7 + 1e-9, f"module {g4:.8f} vs recorded 3.340895", "5e-7")

# ================================================================ B. two points, kappa=1, lam=0.75
seqA = {6: 3.02, 12: 2.98, 24: 2.70, 48: 2.50, 72: 2.41}
seqB = {6: 3.02, 12: 2.86, 24: 2.70, 48: 2.53, 72: 2.41}
g2 = {}
Ts2 = {}
for n in (6, 12, 24, 48, 72, 96):
    Ts2[n] = tm.Trunk(n, "two", KAP, LAM)
    g2[n], _ = tm.least_gain(n, KAP, LAM, "two", tol=TOLG, T=Ts2[n])
devA = max(abs(round(g2[n], 2) - seqA[n]) for n in seqA)
check("B1", "two-point least gain on 6,12,24,48,72 bands rounds to the first reported sequence 3.02,2.98,2.70,2.50,2.41",
      devA < 1e-9, "; ".join(f"n={n}:{g2[n]:.5f}" for n in g2), "exact at 2 decimals")
neg("B1", "the least gain is 2.86 on 12 bands and 2.53 on 48 bands (second report)",
    f"rebuild gives {g2[12]:.4f} and {g2[48]:.4f}", abs(g2[12] - 2.86) > 0.1 and abs(g2[48] - 2.53) > 0.02)
# transcribed: reviewer's blind rebuild (checks/f0_blind_trunk.log) and orchestrator's mini rebuild
# (work/orchestrator, bisection to 2e-4, upper ends of the bracket)
blind2 = {6: 3.02361, 12: 2.97828, 24: 2.70249, 48: 2.49895}
orch2 = {6: 3.0236, 12: 2.9784, 24: 2.7026}
check("B1b", "independent confirmations of the two-point values: reviewer's blind rebuild (to 2e-5) and orchestrator's mini rebuild (to 3e-4)",
      all(abs(g2[n] - v) < 2e-5 for n, v in blind2.items()) and all(abs(g2[n] - v) < 3e-4 for n, v in orch2.items()),
      "max dev blind " + f"{max(abs(g2[n]-v) for n, v in blind2.items()):.1e}" + ", orchestrator "
      + f"{max(abs(g2[n]-v) for n, v in orch2.items()):.1e}")
okb = all(1 + 2 * math.sqrt(2 * LAM / (KAP * n)) - 1e-9 <= g2[n] <= 1 + 2 * math.sqrt(2 * LAM / KAP) + 1e-9 for n in g2)
check("B2", "every two-point least gain lies in the proved bracket [1+2sqrt(2lam/(kappa n)), 1+2sqrt(2lam/kappa)]",
      okb, f"bracket at 96: [{1+2*math.sqrt(2*LAM/96):.4f}, {1+2*math.sqrt(2*LAM):.4f}]")
U = {n: 2 + 4 * math.sqrt(LAM / (KAP * n)) for n in g2}
gaps = [(U[n] - g2[n]) / (U[n] - 2) for n in (24, 48, 72, 96)]
relU = (U[96] - g2[96]) / U[96]
check("B3", "proved gathered bound g* <= 2+4sqrt(lam/(kappa n)) holds; slack relative to U-2 falls with n; slack relative to U at 96 bands",
      all(g2[n] <= U[n] + TOLG for n in g2) and all(a > b for a, b in zip(gaps, gaps[1:])) and gaps[-1] < 0.002
      and relU < 2e-4,
      "U: " + ", ".join(f"{n}:{U[n]:.5f}" for n in g2) + "; (U-g*)/(U-2) 24..96: " + ", ".join(f"{x:.5f}" for x in gaps)
      + f"; (U-g*)/U at 96: {relU:.1e}")
okS = True; marg = []
for n in (24, 96):
    T = Ts2[n]
    c0 = T.c[0]
    q = math.sqrt(2 * LAM / (KAP * c0))
    gam = 2 + q + 2 * LAM / (KAP * c0 * q) + 1e-9
    col = (T.pl["j"] == 0)
    esub = np.where(col, q, 0.0)
    Te = T.send_map(esub, gam)
    marg.append(float(np.min(Te[col] - q)))
    okS &= np.all(Te >= esub - 1e-15)
    okS &= abs(gam - U[n]) < 1e-8
check("B4", "the column sending q=sqrt(2lam/(kappa c0)) on places casting across onto band 0 is a sub-solution at gamma=U(n)",
      okS, f"min margin on column n=24,96: {marg[0]:.2e}, {marg[1]:.2e}", "1e-15")
upper = 1 + 2 * math.sqrt(2 * LAM / KAP)
vac = [n for n in range(1, 40) if 2 + 4 * math.sqrt(LAM / (KAP * n)) >= upper]
check("B4b", "the gathered bound is informative (below the proved upper end 3.4495) exactly from 6 bands on at these parameters",
      vac == [1, 2, 3, 4, 5], f"vacuous for n in {vac}; U(5)={2+4*math.sqrt(LAM/5):.4f}, U(6)={U[6]:.4f}")
check("B5", "two-point least gain keeps falling as the surface is cut finer (6..96), uptake 1, loss 0.75",
      all(g2[a] > g2[b] for a, b in zip((6, 12, 24, 48, 72), (12, 24, 48, 72, 96))),
      f"n=96: {g2[96]:.5f}")
# F2: 'heading for 2' is parameter-dependent
adv = {}
for (kk, ll) in ((1.0, 0.1), (8.0, 0.09)):
    adv[(kk, ll)] = [tm.least_gain(n, kk, ll, "two", tol=TOLG)[0] for n in (6, 24, 96)]
# transcribed: reviewer's adversarial run (checks/f0_adversarial.log)
advrep = {(1.0, 0.1): (1.7596, 1.7565, 1.7563), (8.0, 0.09): (1.2585, 1.2576, 1.2575)}
okadv = all(abs(x - y) < 6e-5 for kl in adv for x, y in zip(adv[kl], advrep[kl]))
okadv &= all(max(adv[kl]) <= 1 + 2 * math.sqrt(2 * kl[1] / kl[0]) + 1e-9 and max(adv[kl]) < 1.9 for kl in adv)
neg("B5", "the two-point least gain heads for 2 as the cut is refined, whatever the uptake and loss",
    "uptake 1, loss 0.1: " + ", ".join(f"{x:.4f}" for x in adv[(1.0, 0.1)]) + f" on 6,24,96 bands (proved upper end {1+2*math.sqrt(0.2):.4f} < 2); "
    "uptake 8, loss 0.09: " + ", ".join(f"{x:.4f}" for x in adv[(8.0, 0.09)]) + f" (upper end {1+2*math.sqrt(2*0.09/8):.4f})",
    okadv)

# ================================================================ C. Shadow landings
okr = True; worstq = 0.0
for kind in ("shadow_len", "shadow_area", "shadow_angle"):
    K10 = tm.landing(24, kind, 10)
    K20 = tm.landing(24, kind, 20)
    okr &= np.all(K10 >= -1e-15) and np.max(np.abs(K10.sum(1) - 1)) < 1e-13
    worstq = max(worstq, float(np.max(np.abs(K10 - K20))))
check("C0", "Shadow landing tables: non-negative, every place's weights sum to one; cell quadrature nq=10 vs 20 agree",
      okr and worstq < 2e-4, f"max |K10-K20| = {worstq:.1e}", "2e-4")
K40 = tm.landing(24, "shadow_len", 40)
d2 = float(np.max(np.abs(tm.landing(24, "shadow_len", 20) - K40)))
check("C0b", "cell quadrature converges under refinement (nq 20 vs 40 closer than 10 vs 20)",
      d2 < float(np.max(np.abs(tm.landing(24, "shadow_len", 10) - K40))), f"|K20-K40|={d2:.1e}")


def F_point(kind, rho, r, D):
    """Fraction of a point's sending landing below radius rho on its stretch [D, r] (own formulas,
    written in rho, not taken from the module)."""
    if kind == "len":
        return (rho - D) / (r - D)
    if kind == "area":
        return (rho * rho - D * D) / (r * r - D * D)
    if kind == "angle":
        s = (rho - D) / (r - D)
        return (2 / math.pi) * (np.arctan(2 * s - 1) + math.pi / 4)
    raise ValueError(kind)


def K_cellavg_own(n, kind, nq=20):
    """Independent cell-average landing table (round the axis: points weighted by r)."""
    I_, J_ = np.tril_indices(n); P = len(I_); edges = np.arange(n + 1) / n
    g, w = np.polynomial.legendre.leggauss(nq); u = (g + 1) / 2; uw = w / 2
    K = np.zeros((P, n))
    for x in range(P):
        i, j = I_[x], J_[x]
        if i == j:
            K[x, i] = 1.0; continue
        R = ((i + u) / n)[:, None, None]; D = ((j + u) / n)[None, :, None]
        W = (uw[:, None] * uw[None, :]) * ((i + u) / n)[:, None]; W = W / W.sum()
        e = np.clip(edges[None, None, j:i + 2], D, R)
        m = np.diff(F_point(kind, e, R, D), axis=2)
        K[x, j:i + 1] = np.einsum("ab,abk->k", W, m)
    return K


worstown = {k: float(np.max(np.abs(tm.landing(12, "shadow_" + k) - K_cellavg_own(12, k)))) for k in ("len", "area", "angle")}
check("C0d", "the module's Shadow tables equal an independently written cell average (own profile formulas, 20x20 points), n=12",
      all(v < 2e-6 for v in worstown.values()), ", ".join(f"{k} {v:.1e}" for k, v in worstown.items()), "2e-6")
# planar-angle profile against traced rays in the meridian half-plane (a check of the CDF formula only)
r_, D_ = 0.8, 0.2
th = (np.arange(200000) + 0.5) / 200000 * (math.pi / 2)
tt = (r_ - D_) / (np.sin(th) + np.cos(th))
rho = r_ - tt * np.sin(th)
s_emp = (rho - D_) / (r_ - D_)
sg = np.array([0.1, 0.3, 0.5, 0.77, 0.95])
emp = np.array([(s_emp <= x).mean() for x in sg])
formula = (2 / math.pi) * (np.arctan(2 * sg - 1) + math.pi / 4)
check("C0c", "angle-even profile formula: rays spread evenly in planar angle between the two arms, in the meridian half-plane, land with CDF (2/pi)(atan(2s-1)+pi/4)",
      np.max(np.abs(emp - formula)) < 2e-5 and np.all(np.abs(rho - (D_ + (r_ - D_) * s_emp)) < 1e-12),
      f"max dev {np.max(np.abs(emp-formula)):.1e}", "2e-5 (midpoint rule in angle)")

gS = {}; TS = {}
NSH = (12, 24, 48, 96)
for kind in ("shadow_len", "shadow_area", "shadow_angle"):
    for n in NSH:
        TS[(kind, n)] = tm.Trunk(n, kind, KAP, LAM)
        gS[(kind, n)], _ = tm.least_gain(n, KAP, LAM, kind, tol=TOLG, T=TS[(kind, n)])
lim = {}; ords = {}
for kind in ("shadow_len", "shadow_area", "shadow_angle"):
    v = [gS[(kind, n)] for n in NSH]
    d = [v[0] - v[1], v[1] - v[2], v[2] - v[3]]
    rr = [d[0] / d[1], d[1] / d[2]]
    lim[kind] = v[3] - d[2] / 3
    # independent pins of the extrapolation: (a) the same second-order step from the coarser triple;
    # (b) Aitken's limit from the three finest values (no order assumed)
    lim_coarse = v[2] - d[1] / 3
    aitken = v[3] - d[2] ** 2 / (d[1] - d[2])
    p_est = [math.log2(x) for x in rr]
    ords[kind] = (p_est, lim_coarse, aitken)
    check(f"C1-{kind[7:]}", f"{kind} least gain settles under the cell-average convention: differences shrink by about 4 per halving",
          all(3.3 < x < 4.6 for x in rr) and all(x > 0 for x in d),
          "g*: " + ", ".join(f"{x:.6f}" for x in v) + f"; ratios {rr[0]:.2f},{rr[1]:.2f}; Richardson limit {lim[kind]:.5f}",
          "ratio in (3.3,4.6)")
    check(f"C5-{kind[7:]}", f"{kind}: extrapolation order pinned: estimated order within 0.25 of 2, and the stated limit agrees with the coarser-triple limit and Aitken's limit",
          all(abs(p - 2) < 0.25 for p in p_est) and abs(lim[kind] - lim_coarse) < 1e-4 and abs(lim[kind] - aitken) < 1e-4,
          f"orders {p_est[0]:.3f}, {p_est[1]:.3f}; limit {lim[kind]:.5f}, coarser {lim_coarse:.5f}, Aitken {aitken:.5f}", "1e-4")
    T = TS[(kind, 96)]
    lo_b = 1 + 2 * math.sqrt(LAM / (KAP * T.c.max())); hi_b = 1 + 2 * math.sqrt(LAM / (KAP * T.c.min()))
    check(f"C2-{kind[7:]}", f"{kind}: least gain in the proved bracket for any conserving landing (every band fed)",
          lo_b - 1e-9 <= gS[(kind, 96)] <= hi_b + 1e-9 and T.feed.min() > 0,
          f"[{lo_b:.4f}, {hi_b:.4f}] contains {gS[(kind,96)]:.5f}; min feed {T.feed.min():.1e}")
check("C3", "at the reported range's two-decimal precision all three limits lie in [2.92, 3.06] (len, area, angle)",
      all(2.92 - 1e-12 <= round(x, 2) <= 3.06 + 1e-12 for x in lim.values()),
      ", ".join(f"{k[7:]} {x:.5f} -> {round(x,2):.2f}" for k, x in lim.items()))
check("C3b", "at four decimals the angle-even limit is 0.0012 below 2.92 (a margin finer than the reported precision; not a refutation); its values on 12 and 24 bands are above 2.92",
      0.0008 < 2.92 - lim["shadow_angle"] < 0.0016 and gS[("shadow_angle", 12)] > 2.92 and gS[("shadow_angle", 24)] > 2.92,
      f"2.92 - limit = {2.92-lim['shadow_angle']:.5f}; n=12,24: {gS[('shadow_angle',12)]:.5f}, {gS[('shadow_angle',24)]:.5f}")
check("C4", "no profile tried comes near 3.06: the largest limit is more than 0.05 below it",
      3.06 - max(lim.values()) > 0.05, ", ".join(f"{k[7:]} {x:.4f}" for k, x in lim.items())
      + f"; gap {3.06-max(lim.values()):.4f}")

# ---- convention dependence: cell centre (A) and inclusive bands (B), own tables


def K_conv(n, kind, conv):
    I_, J_ = np.tril_indices(n); P = len(I_); mid = (np.arange(n) + 0.5) / n; edges = np.arange(n + 1) / n
    K = np.zeros((P, n))
    for x in range(P):
        i, j = I_[x], J_[x]
        if i == j:
            K[x, i] = 1.0; continue
        if conv == "centre":
            r, D = mid[i], mid[j]
            e = np.clip(edges[j:i + 2], D, r)
            K[x, j:i + 1] = np.diff(F_point(kind, e, r, D))
        elif conv == "inclusive":
            ks = np.arange(j, i + 1); wk = np.ones(len(ks)) if kind == "len" else mid[ks]
            K[x, ks] = wk / wk.sum()
    return K


gC = {}; TC = {}
for conv, kinds in (("centre", ("len", "area", "angle")), ("inclusive", ("len", "area"))):
    for kind in kinds:
        for n in NSH:
            TC[(conv, kind, n)] = tm.Trunk(n, "two", KAP, LAM, K=K_conv(n, kind, conv))
            gC[(conv, kind, n)], _ = tm.least_gain(n, KAP, LAM, "two", tol=TOLG, T=TC[(conv, kind, n)])
print("--- convention table: least gain on 12, 24, 48, 96 bands; difference ratios; extrapolated limit", flush=True)
convlim = {}
for (conv, kind) in sorted({(c, k) for (c, k, _) in gC}):
    v = [gC[(conv, kind, n)] for n in NSH]; d = [v[0] - v[1], v[1] - v[2], v[2] - v[3]]
    rr = [d[0] / d[1], d[1] / d[2]]
    L = v[3] - d[2] / 3 if conv == "centre" else 2 * v[3] - v[2]
    convlim[(conv, kind)] = (v, rr, L)
    print(f"    {conv:9s} {kind:5s} " + " ".join(f"{x:.5f}" for x in v) + f" | ratios {rr[0]:.2f},{rr[1]:.2f} | limit "
          f"({'2nd' if conv=='centre' else '1st'} order) {L:.5f} | cell-average limit {lim['shadow_'+kind]:.5f}", flush=True)
okA = all(3.3 < x < 4.6 for k in ("len", "area", "angle") for x in convlim[("centre", k)][1]) and \
    all(abs(convlim[("centre", k)][2] - lim["shadow_" + k]) < 1e-4 for k in ("len", "area", "angle"))
okB = all(1.6 < x < 2.3 for k in ("len", "area") for x in convlim[("inclusive", k)][1]) and \
    all(abs(convlim[("inclusive", k)][2] - lim["shadow_" + k]) < 5e-4 for k in ("len", "area"))
dlat = max(abs(gC[("inclusive", k, 12)] - gS[("shadow_" + k, 12)]) for k in ("len", "area"))
check("X1", "the convention changes lattice values and convergence order, not the limit: cell centre second order, inclusive bands first order, limits within 1e-4 and 5e-4 of the cell-average limits",
      okA and okB and dlat > 0.02, f"largest lattice difference at 12 bands {dlat:.4f}", "1e-4 (centre), 5e-4 (inclusive, 1st-order extrapolation)")
# transcribed: reviewer's blind conventions A and B (checks/f0_blind_trunk*.log, f0_independent.log)
blindA = {"len": (2.94932, 2.94332, 2.94174, 2.94133), "area": (2.99329, 2.98495, 2.98269, 2.98211),
          "angle": (2.92657, 2.92082, 2.91934, 2.91896)}
blindB = {"len": (2.97359, 2.95827, 2.95004, 2.94572), "area": (3.03183, 3.00854, 2.99569, 2.98893)}
# transcribed: orchestrator's mini rebuild with cell-centre stretches, 12, 24, 48 bands (bisection to 2e-4)
orchA = {"len": (2.9495, 2.9434, 2.9418), "area": (2.9934, 2.9850, 2.9828)}
okX = all(abs(gC[("centre", k, n)] - v) < 2e-5 for k, vs in blindA.items() for n, v in zip(NSH, vs))
okX &= all(abs(gC[("inclusive", k, n)] - v) < 2e-5 for k, vs in blindB.items() for n, v in zip(NSH, vs))
okX &= all(abs(gC[("centre", k, n)] - v) < 3e-4 for k, vs in orchA.items() for n, v in zip(NSH, vs))
check("X2", "independent confirmations of the Shadow values: reviewer's blind conventions A and B (to 2e-5) and the orchestrator's cell-centre rebuild (to 3e-4)",
      okX, "max dev blind A " + f"{max(abs(gC[('centre',k,n)]-v) for k, vs in blindA.items() for n, v in zip(NSH, vs)):.1e}"
      + ", blind B " + f"{max(abs(gC[('inclusive',k,n)]-v) for k, vs in blindB.items() for n, v in zip(NSH, vs)):.1e}"
      + ", orchestrator " + f"{max(abs(gC[('centre',k,n)]-v) for k, vs in orchA.items() for n, v in zip(NSH, vs)):.1e}")

# ================================================================ D. where the lit state sits
print("--- D table: kind, n, gamma/g*, store argmax (fraction A->rim), max store, store band0, store rim, "
      "I argmax, I band0/I max, place of max sending (r,D)", flush=True)
Dres = {}
cases = [("two", 48, Ts2[48], g2[48]), ("two", 96, Ts2[96], g2[96])] + \
        [(k, 48, TS[(k, 48)], gS[(k, 48)]) for k in ("shadow_len", "shadow_area", "shadow_angle")]
for kind, n, T, g0 in cases:
    for f in (1.0, 1.01, 1.5):
        e, inf = tm.greatest_rest(n, g0 * f + (1e-9 if f == 1.0 else 0), KAP, LAM, kind, T=T)
        I = T.arrivals(e); s = T.rest_share(I)
        x = int(np.argmax(e))
        Dres[(kind, n, f)] = (T.mid[np.argmax(s)], s.max(), s[0], s[-1], T.mid[np.argmax(I)], I[0] / I.max(),
                              T.mid[T.pl["i"][x]], T.mid[T.pl["j"][x]], inf["status"], s, I, e)
        print(f"    {kind:12s} n={n:3d} x{f:<5} store peak {Dres[(kind,n,f)][0]:.3f} max {s.max():.3f} band0 {s[0]:.3f} "
              f"rim {s[-1]:.3f} | I peak {T.mid[np.argmax(I)]:.3f} I0/Imax {I[0]/I.max():.3f} | "
              f"max sending {e.max():.3f} at r={T.mid[T.pl['i'][x]]:.3f},D={T.mid[T.pl['j'][x]]:.3f} [{inf['status']}]", flush=True)
okD1 = all(Dres[("two", n, f)][0] == Ts2[n].mid[0] for n in (48, 96) for f in (1.0, 1.01, 1.5))
check("D1", "two points: the lit state's store and arrivals peak on the band next to A at every level tried",
      okD1 and all(Dres[("two", n, f)][4] == Ts2[n].mid[0] for n in (48, 96) for f in (1.0, 1.01, 1.5)),
      f"n=48 store at band0 at the fold {Dres[('two',48,1.0)][2]:.3f}, x1.01 {Dres[('two',48,1.01)][2]:.3f}, x1.5 {Dres[('two',48,1.5)][2]:.3f}")
pred = {n: 1 / (1 + math.sqrt(LAM / (KAP * n))) for n in (48, 96)}
check("D2", "two points at the fold: band-0 store is near the gathered-state value 1/(1+sqrt(lam/(kappa n))) (0.889 at n=48)",
      all(abs(Dres[("two", n, 1.0)][2] - pred[n]) < 0.01 for n in (48, 96)),
      f"n=48 {Dres[('two',48,1.0)][2]:.4f} vs {pred[48]:.4f}; n=96 {Dres[('two',96,1.0)][2]:.4f} vs {pred[96]:.4f}", "0.01")


def c_two(r): return (1 + r * r) / (4 * r)
def c_len(r): return r * quad(lambda t: -math.log1p(-t) / t ** 3, r, 1, limit=200)[0]
def c_area(r): return (1 + r) * math.log(1 + r) - (1 - r) * math.log(1 - r) - 2 * r * math.log(2 * r)
def c_ang(r): return (2 / math.pi) / r * quad(lambda R: R * (0.5 * math.log1p(r * r / (R - r) ** 2) + math.atan(r / (R - r))),
                                              r, 1, limit=200, points=[r])[0]
def c_flat(r): return (1 - r * r) / 2


CF = {"shadow_len": c_len, "shadow_area": c_area, "shadow_angle": c_ang}
xs = np.linspace(0.002, 0.998, 499)
cmax = {k: float(xs[np.argmax([f(x) for x in xs])]) for k, f in CF.items()}
okD3 = all(abs(Dres[(k, 48, 1.5)][0] - cmax[k]) <= 1.0 / 48 + 0.005 for k in CF)
check("D3", "Shadow at 1.5 x g*: the store peaks where level sending is counted most thickly per unit of surface (argmax c), cell-average convention",
      okD3, "; ".join(f"{k[7:]}: store peak {Dres[(k,48,1.5)][0]:.3f}, argmax c {cmax[k]:.3f}" for k in CF), "one band + 0.005")
okD4 = all(Dres[(k, 48, f)][0] > 0.1 and Dres[(k, 48, f)][2] > 0.1 for k in ("shadow_len", "shadow_angle") for f in (1.01, 1.5))
check("D4", "Shadow (len, angle): the lit state is not gathered at A and the band next to A is not faint (store > 0.1); "
      "area-even: band next to A holds a small store",
      okD4, "band0 store x1.01: " + ", ".join(f"{k[7:]} {Dres[(k,48,1.01)][2]:.3f}" for k in CF))
# per quantity, len-even at 1.5 g*: nearly level store share from A to 0.2 of the way
sL = Dres[("shadow_len", 48, 1.5)][9]; mL = TS[("shadow_len", 48)].mid
win = sL[mL <= 0.2]
sAr = Dres[("shadow_area", 48, 1.5)][9]; winA = sAr[mL <= 0.2]
check("D5", "length-even, 1.5 x g*, 48 bands: store share nearly level from A to 0.2 of the way (spread under 2% of the crest), unlike area-even (spread over 30%); band next to A against the crest",
      (win.max() - win.min()) / sL.max() < 0.02 and (winA.max() - winA.min()) / sAr.max() > 0.3
      and abs(sL[0] - 0.812) < 0.0015 and abs(sL.max() - 0.822) < 0.0015,
      f"len band0 {sL[0]:.4f}, crest {sL.max():.4f} at {mL[np.argmax(sL)]:.3f}, spread on [0, 0.2] {win.max()-win.min():.4f}; "
      f"area spread on [0, 0.2] {winA.max()-winA.min():.4f} (crest {sAr.max():.4f})", "2% / 30% of the crest")
b0area = []
for n in NSH:
    T = TS[("shadow_area", n)]
    e, _ = tm.greatest_rest(n, 1.5 * gS[("shadow_area", n)], KAP, LAM, "shadow_area", T=T)
    s = T.rest_share(T.arrivals(e)); b0area.append((s[0], s.max()))
check("D6", "area-even, 1.5 x g*: the band next to A empties as the surface is cut finer while the crest stays",
      all(a[0] > b[0] + 0.05 for a, b in zip(b0area, b0area[1:])) and max(x[1] for x in b0area) - min(x[1] for x in b0area) < 0.002
      and all(abs(b0area[k][0] - v) < 0.0015 for k, v in enumerate((0.579, 0.450, 0.316, 0.200))),   # pinned after the recheck
      "band0 on 12,24,48,96: " + ", ".join(f"{x[0]:.3f}" for x in b0area) + "; crest " + ", ".join(f"{x[1]:.4f}" for x in b0area))
shC = {}
for conv in ("centre", "inclusive"):
    T = TC[(conv, "len", 48)]
    e, _ = tm.greatest_rest(48, 1.5 * gC[(conv, "len", 48)], KAP, LAM, "two", T=T)
    s = T.rest_share(T.arrivals(e)); shC[conv] = (s[0], s.max(), T.mid[np.argmax(s)], T.c[0])
check("D7", "near A the lit state depends on the convention: length-even, 1.5 x g*, 48 bands: cell centre band0 0.814 (crest at 0.177); inclusive bands put the crest ON the band next to A (counting factor there near 2, not 1)",
      abs(shC["centre"][0] - 0.814) < 0.0015 and abs(shC["centre"][2] - 0.177) < 0.011 and shC["inclusive"][2] < 0.011
      and shC["inclusive"][3] > 1.8,
      f"centre band0 {shC['centre'][0]:.4f} crest {shC['centre'][1]:.4f} at {shC['centre'][2]:.3f}; inclusive band0 {shC['inclusive'][0]:.4f} "
      f"crest at {shC['inclusive'][2]:.3f}, c0 {shC['inclusive'][3]:.3f}")

# ================================================================ E. the surface round trip
def top(kind, n, w):
    M, pl = tm.sym_round_trip(n, kind, weights=w)
    ev, V = np.linalg.eigh(M)
    v = V[:, -1] / np.sqrt(pl["area"]); v = v * np.sign(v.sum()); v = v / np.abs(v).max()
    return ev, v, pl, M


NS = (12, 24, 48, 96, 192)
E = {}
for w in ("slice", "axis"):
    for kind in ("two", "shadow_flat", "shadow_len", "shadow_area", "shadow_angle"):
        for n in NS:
            ev, v, pl, M = top(kind, n, w)
            sc = n * n if kind == "shadow_flat" else 1.0
            E[(w, kind, n)] = (ev[-1] / sc, ev[-2] / sc, pl["mid"][np.argmax(v)], v[0], v[-1],
                               math.sqrt((M ** 2).sum()) / sc, v, pl["mid"])
print("--- E table: weights, landing, n, top value, second, top-pattern peak, pattern at band next to A, at rim, HS norm", flush=True)
for key in E:
    t_, s_, pk, v0, vr, hs = E[key][:6]
    print(f"    {key[0]:5s} {key[1]:12s} n={key[2]:3d} top {t_:.6f} second {s_:.6f} peak {pk:.4f} v(A) {v0:.4f} v(rim) {vr:.4f} HS {hs:.5f}")
check("E1", "flat slice, two points: largest value is exactly 1/2 and the next 1/4 on every lattice (latA_eq: (1/4)I + (1/(4n))J)",
      all(abs(E[("slice", "two", n)][0] - 0.5) < 1e-12 and abs(E[("slice", "two", n)][1] - 0.25) < 1e-12 for n in NS),
      f"n=192: {E[('slice','two',192)][0]:.15f}, {E[('slice','two',192)][1]:.15f}", "1e-12")
neg("E1", "the two-point round trip's largest value is not a number that converges as the cut is refined",
    "in the flat slice it is 1/2 on every lattice (it converges); the claim holds only round the axis",
    all(abs(E[("slice", "two", n)][0] - 0.5) < 1e-12 for n in NS))
r2 = [E[("axis", "two", n)][0] / n for n in NS]
check("E2", "round the axis, two points: largest value grows like n/4 (unbounded multiplier toward A), pattern on band 0",
      all(abs(x - 0.25) < 0.01 for x in r2) and all(E[("axis", "two", n)][2] == E[("axis", "two", n)][7][0] for n in NS),
      "top/n: " + ", ".join(f"{x:.5f}" for x in r2), "0.01")
okd = True
for n in (12, 96):
    S = tm.surface_round_trip(n, "two", per_area=True); cc = tm.Trunk(n, "two").c
    okd &= np.max(np.abs(np.diag(S) - (cc / 2 + 1 / (4 * n)))) < 1e-12
    okd &= np.linalg.eigvalsh(tm.sym_round_trip(n, "two")[0])[-1] >= (n * n + 1) / (4 * n) - 1e-12
check("E2b", "round the axis, two points: diagonal of the round trip = c_k/2 + 1/(4n) exactly; top value >= (n^2+1)/(4n)",
      okd, f"n=192 top {E[('axis','two',192)][0]:.6f} >= {(192**2+1)/768:.6f}", "1e-12")
fl = [E[("slice", "shadow_flat", n)][0] for n in NS]
err = [abs(x - 1 / math.pi ** 2) for x in fl]
sinc = []
for n in NS:
    v = E[("slice", "shadow_flat", n)][6]; m = E[("slice", "shadow_flat", n)][7]
    u = np.sin(math.pi * m); sinc.append(float(np.dot(v, u) / np.linalg.norm(v) / np.linalg.norm(u)))
check("E3", "flat slice, flat profile: top value -> 1/pi^2 at O(1/n), second/top -> 1/4, top pattern -> sin(pi rho), peak -> 1/2",
      all(a > b for a, b in zip(err, err[1:])) and err[-1] < 0.0017 and 1.7 < err[-2] / err[-1] < 2.3
      and abs(E[("slice", "shadow_flat", 192)][1] / fl[-1] - 0.25) < 0.002 and 1 - sinc[-1] < 3e-5
      and (1 - sinc[-2]) / (1 - sinc[-1]) > 3 and abs(E[("slice", "shadow_flat", 192)][2] - 0.5) < 0.01,
      f"top {fl[-1]:.6f} vs {1/math.pi**2:.6f}, err ratio {err[-2]/err[-1]:.2f}, 1-corr with sin(pi rho) n=96,192: "
      f"{1-sinc[-2]:.1e}, {1-sinc[-1]:.1e}", "O(1/n) value, 1-corr shrinking >3x per halving")
n = 96; Kf = tm.landing(n, "shadow_flat", weights="slice"); plf = tm.places(n, "slice")
Gm = Kf.T @ (plf["a"][:, None] * Kf)
m_ = plf["mid"]; Tk = np.minimum.outer(m_, m_) * (1 - np.maximum.outer(m_, m_))
n2 = 192; Kf2 = tm.landing(n2, "shadow_flat", weights="slice"); plf2 = tm.places(n2, "slice")
Gm2 = Kf2.T @ (plf2["a"][:, None] * Kf2); m2 = plf2["mid"]
Tk2 = np.minimum.outer(m2, m2) * (1 - np.maximum.outer(m2, m2))
check("E4", "flat slice, flat profile: lattice round trip -> kernel min(rho,rho')(1-max(rho,rho')) at O(1/n)",
      np.max(np.abs(Gm - Tk)) < 1.0 / n and np.max(np.abs(Gm2 - Tk2)) < 0.6 * np.max(np.abs(Gm - Tk)),
      f"max dev n=96 {np.max(np.abs(Gm-Tk)):.2e}, n=192 {np.max(np.abs(Gm2-Tk2)):.2e}", "1/n")


def shoot(mu):
    r0 = 1e-7
    f = lambda r, y: [y[1] / (2 * r * r / (1 + r * r)), -mu * r * y[0]]
    s = solve_ivp(f, [r0, 1], [1 - mu * r0 / 4, -mu * r0 ** 2 / 2], rtol=1e-11, atol=1e-13)
    return s.y[0, -1]


mu1 = brentq(shoot, 2.0, 8.0, xtol=1e-12)
ax = [E[("axis", "shadow_flat", n)][0] for n in NS]
erx = [abs(x - 1 / mu1) for x in ax]
check("E5", "round the axis, flat profile: top value -> 1/mu1 of the derived Sturm-Liouville problem (O(1/n)); pattern peaks AT A",
      all(a > b for a, b in zip(erx, erx[1:])) and erx[-1] < 0.006 and 1.7 < erx[-2] / erx[-1] < 2.3
      and all(E[("axis", "shadow_flat", n)][3] == 1.0 for n in NS),
      f"1/mu1 = {1/mu1:.6f}; lattice n=192 {ax[-1]:.6f}; err ratio {erx[-2]/erx[-1]:.2f}", "O(1/n)")
okH = True; txt = []
for w in ("slice", "axis"):
    for kind in ("shadow_len", "shadow_area", "shadow_angle"):
        h = [E[(w, kind, n)][5] for n in NS]; d = np.diff(h)
        t_ = [E[(w, kind, n)][0] for n in NS]; dt = np.abs(np.diff(t_))
        okH &= all(d > 0) and d[-1] / d[-2] < 0.6 and all(dt[1:] < 0.35 * dt[:-1])
        txt.append(f"{w}/{kind[7:]} HS {h[-1]:.4f} (step ratio {d[-1]/d[-2]:.2f}), top {t_[-1]:.6f}")
check("E6", "every conserving Shadow round trip: Hilbert-Schmidt norm and top value converge under refinement",
      okH, "; ".join(txt))
okP = True; txt = []
for kind in ("shadow_len", "shadow_area", "shadow_angle"):
    v0 = [E[("axis", kind, n)][3] for n in NS]
    pk = [E[("axis", kind, n)][2] for n in NS]
    txt.append(f"{kind[7:]} v(A) {v0[-1]:.3f} peak {pk[-1]:.3f}")
okP &= E[("axis", "shadow_len", 192)][3] > 0.9 and E[("axis", "shadow_angle", 192)][3] > 0.5
okP &= E[("axis", "shadow_area", 192)][3] < 0.6 * E[("axis", "shadow_area", 96)][3]
check("E7", "round the axis, top pattern at A: len and angle stay well above zero; area-even goes to zero (halves per halving)",
      okP, "; ".join(txt))
okS2 = all(E[("slice", k, 192)][3] < 0.6 * E[("slice", k, 96)][3] for k in ("shadow_len", "shadow_area", "shadow_angle")) \
    and all(abs(E[("slice", k, 192)][2] - 0.5) < 0.01 for k in ("shadow_len", "shadow_angle"))
neg("E7", "every Shadow top pattern is zero at A (true in the flat slice for every profile)",
    f"round the axis the length-even pattern is {E[('axis','shadow_len',192)][3]:.3f} of its peak on the band next to A, flat profile 1.000",
    okS2 and E[("axis", "shadow_len", 192)][3] > 0.9)
okQ = True
for kind in ("two", "shadow_len", "shadow_area", "shadow_angle"):
    for n in (12, 48):
        Q = tm.surface_round_trip(n, kind, per_area=False)
        okQ &= np.max(np.abs(Q.sum(0) - 1)) < 1e-12 and abs(np.max(np.abs(np.linalg.eigvals(Q))) - 1) < 1e-10
for conv, kind in (("centre", "len"), ("inclusive", "area")):
    Kc = K_conv(12, kind, conv); plc = tm.places(12); Gc = Kc.T @ (plc["a"][:, None] * Kc); Qc = Gc / (Kc.T @ plc["a"])[None, :]
    okQ &= np.max(np.abs(Qc.sum(0) - 1)) < 1e-12 and abs(np.max(np.abs(np.linalg.eigvals(Qc))) - 1) < 1e-10
Qf = tm.surface_round_trip(12, "shadow_flat", per_area=False)
check("E8", "every conserving landing (rows sum to one): the trunk's shared-out round trip on amounts has column sums one and largest value 1; the non-conserving flat profile does not",
      okQ and np.min(Qf.sum(0)) > 1.5, f"n=12,48, four module landings and two other conventions; flat profile column sums {np.min(Qf.sum(0)):.2f}..{np.max(Qf.sum(0)):.2f}", "1e-10")
okc = True; okw = True; okpin = True; txt = []
REF24 = {"shadow_len": 0.0067, "shadow_area": 0.0327, "shadow_angle": 0.0094}   # pinned after the recheck
for kind, f in CF.items():
    worst_ex = 0.0; worst_rec = 0.0
    for n in (24, 96):
        T = TS[(kind, n)] if (kind, n) in TS else tm.Trunk(n, kind)
        ii, jj = T.pl["i"], T.pl["j"]; dg = (ii == jj)
        a_ex = T.a.copy(); a_ex[dg] = (ii[dg] + 2.0 / 3.0) / (2.0 * n ** 3)   # exact r-integral of the half cell
        feed_ex = T.KT @ a_ex
        # the records' weight gives the half cell (k,k) the weight mid_k/(2n^2); the exact integral is larger by 1/(12 n^3),
        # and that half cell lands wholly on band k
        okw &= np.max(np.abs((feed_ex - T.feed) * 12 * n ** 3 - 1.0)) < 1e-9
        worst_rec = max(worst_rec, float(np.max(np.abs(feed_ex - T.feed) / feed_ex)))
        if n == 24 and kind in REF24:
            rel24 = (feed_ex - T.feed) / feed_ex
            okpin &= (int(np.argmax(rel24)) == 0) and abs(float(rel24[0]) - REF24[kind]) < 5e-4
        for k in range(n):
            Fk = quad(lambda r: f(r) * r, k / n, (k + 1) / n, limit=200, epsabs=1e-15, epsrel=1e-12)[0]
            worst_ex = max(worst_ex, abs(feed_ex[k] - Fk) / Fk)
    okc &= worst_ex < 1e-6   # module tables use 10x10 points per cell (C0: entries within 4e-7 of 20x20)
    txt.append(f"{kind[7:]} exact-weight rel {worst_ex:.1e}, records-weight rel up to {worst_rec:.1e}")
check("E9", "every band, 24 and 96 bands: lattice feed with the exact weight of the diagonal half cells = continuum integral of c(rho) rho over the band; the records' weights differ from it by exactly 1/(12 n^3) per band",
      okc and okw and okpin, "; ".join(txt) + "; on 24 bands the shortfall is largest on the band next to A: 0.0067 / 0.0327 / 0.0094 of the feed (len / area / angle), pinned to 5e-4",
      "1e-6 (exact weights; the module's cell quadrature); 1e-9 relative on the 1/(12 n^3) term")


def k_len(rho, r, D): return 1.0 / (r - D)
def k_area(rho, r, D): return 2 * rho / (r * r - D * D)
def k_ang(rho, r, D):
    L = r - D; s = (rho - D) / L
    return (2 / math.pi) / (L * (s * s + (1 - s) ** 2))


def c_direct(k, rho):
    """(1/rho) * int_{r=rho}^1 r int_{D=0}^{rho} k(rho; r, D) dD dr, nested quadrature of the landing density."""
    inner = lambda r: quad(lambda D: k(rho, r, D), 0, rho, limit=200, epsabs=1e-14, epsrel=1e-12)[0]
    return quad(lambda r: r * inner(r), rho, 1, limit=200, epsabs=1e-14, epsrel=1e-12)[0] / rho


import warnings
with warnings.catch_warnings():
    warnings.simplefilter("ignore")
    devc = {nm: max(abs(c_direct(k, r) - f(r)) / f(r) for r in (0.05, 0.2, 0.5, 0.8))
            for nm, k, f in (("len", k_len, c_len), ("area", k_area, c_area), ("angle", k_ang, c_ang))}
check("E9c", "closed forms for arrivals per unit of surface equal the direct double integral of the landing density, rho = 0.05, 0.2, 0.5, 0.8",
      all(v < 1e-9 for v in devc.values()), ", ".join(f"{k} rel {v:.1e}" for k, v in devc.items()), "1e-9")
lims = {"shadow_len": (c_len(1e-5), 1.0), "shadow_angle": (c_ang(1e-5), 2 / math.pi)}
ar = [c_area(x) / (2 * x * math.log(1 / x)) for x in (1e-5, 1e-6)]
check("E10", "per unit of surface near A (level sending): len -> 1, angle -> 2/pi, area -> 0 like 2 rho ln(1/rho), flat -> 1/2; two points -> infinity",
      all(abs(a - b) < 2e-4 for a, b in lims.values()) and all(abs(x - 1) < 0.12 for x in ar) and ar[1] < ar[0]
      and c_two(1e-5) > 1e4 and abs(c_flat(1e-5) - 0.5) < 1e-9,
      "; ".join(f"{k[7:]} c(1e-5)={a:.6f} vs {b:.6f}" for k, (a, b) in lims.items())
      + f"; area c/(2 rho ln(1/rho)) at 1e-5,1e-6: {ar[0]:.4f}, {ar[1]:.4f}; area c(1e-5)={c_area(1e-5):.2e}; two c(1e-5)={c_two(1e-5):.0f}",
      "2e-4 (len, angle: correction ~ (rho/2)ln(1/rho)); 0.12 (area ratio, correction ~ 1/ln(1/rho))")
band0 = {k: [tm.Trunk(n, k).c[0] for n in (24, 96)] for k in CF}
check("E10b", "the band next to A on the lattice approaches those limits (len, angle bounded; area falls; two points = n/2), cell-average convention",
      abs(band0["shadow_len"][1] - 1) < abs(band0["shadow_len"][0] - 1) and band0["shadow_area"][1] < band0["shadow_area"][0]
      and abs(band0["shadow_angle"][1] - 2 / math.pi) < abs(band0["shadow_angle"][0] - 2 / math.pi),
      "; ".join(f"{k[7:]} {v[0]:.4f}->{v[1]:.4f}" for k, v in band0.items()))
mass = {k: quad(lambda r: f(r) * r, 0, 1e-3)[0] for k, f in list(CF.items()) + [("two", c_two)]}
check("E11", "W-099 reading 1 (L1 read as distance to A): what lands within radius 1e-3 of A is tiny for every landing (A itself receives nothing)",
      all(v < 1e-3 for v in mass.values()), ", ".join(f"{k}: {v:.2e}" for k, v in mass.items()))
T12 = tm.Trunk(12, "two")
J0 = T12.jacG(np.zeros(12)); epsv = [1e-4, 1e-5]
quadr = [np.max(T12.send_map(np.full(len(T12.a), ee), 3.0)) / ee for ee in epsv]
check("E12", "at silence the trunk's linear part is zero (store at zero sends nothing back): J(0)=0, T(eps) = O(eps^2)",
      np.max(np.abs(J0)) == 0 and abs(quadr[0] / quadr[1] - 10) < 0.15, "ratio should be 10; " f"T(eps)/eps at 1e-4,1e-5: {quadr[0]:.3e}, {quadr[1]:.3e}")

# ================================================================ G. runs (continuous time)
n = 12; T = tm.Trunk(n, "two", KAP, LAM); gr = 1.5 * g2[12]
eg, _ = tm.greatest_rest(n, gr, KAP, LAM, "two", T=T)
P = len(T.a)
sig_top = np.full(n, 1.0)
R1 = tm.run(n, "two", KAP, LAM, gr, (0, 400), e0=np.full(P, gr), sigma0=sig_top, t_eval=[0, 200, 400], T=T)
R1b = tm.run(n, "two", KAP, LAM, gr, (0, 400), e0=np.full(P, gr), sigma0=sig_top, t_eval=[0, 200, 400], T=T, rtol=1e-10, atol=1e-12)
d_end = float(np.max(np.abs(R1["e"][-1] - eg)))
check("G1", "run from the top (all sending gamma, stores full) ends at the greatest resting state (C-080 T5)",
      d_end < 1e-5 and float(np.max(np.abs(R1["e"][-1] - R1b["e"][-1]))) < 1e-6,
      f"|e(400)-greatest| = {d_end:.1e}; rtol 1e-8 vs 1e-10 diff {np.max(np.abs(R1['e'][-1]-R1b['e'][-1])):.1e}", "1e-5")
R0 = tm.run(n, "two", KAP, LAM, gr, (0, 50), e0=np.zeros(P), sigma0=np.zeros(n), t_eval=[50], T=T)
check("G2", "run from silence stays silent", np.max(np.abs(R0["e"])) == 0 and np.max(np.abs(R0["sigma"])) == 0,
      f"max {np.max(np.abs(R0['e'])):.1e}")
rng = np.random.default_rng(7)
eA = rng.uniform(0, 1, P) * gr; eB = np.minimum(eA + rng.uniform(0, 0.5, P), gr)
sA = rng.uniform(0, 0.5, n); sB = np.minimum(sA + 0.2, 1.0)
tg = np.linspace(0, 30, 61)
RA = tm.run(n, "two", KAP, LAM, gr, (0, 30), e0=eA, sigma0=sA, t_eval=tg, tau=np.linspace(0.5, 2, P), T=T)
RB = tm.run(n, "two", KAP, LAM, gr, (0, 30), e0=eB, sigma0=sB, t_eval=tg, tau=np.linspace(0.5, 2, P), T=T)
check("G3", "runs keep order (per-place rates 0.5..2, starts ordered)",
      np.all(RA["e"] <= RB["e"] + 1e-9) and np.all(RA["sigma"] <= RB["sigma"] + 1e-9),
      f"min gap e {np.min(RB['e']-RA['e']):.1e}, stores {np.min(RB['sigma']-RA['sigma']):.1e}", "1e-9")
gl = 0.9 * g2[12]
RL = tm.run(n, "two", KAP, LAM, gl, (0, 3000), e0=np.full(P, gl), sigma0=np.ones(n), t_eval=[3000], T=T)
check("G4", "below the least gain the run from the top ends silent", np.max(RL["e"][-1]) < 1e-3, f"max e(3000) {np.max(RL['e'][-1]):.1e}", "1e-3")
gfun = lambda t: gr * (1 + 0.1 * math.sin(t))
RN1 = tm.run(n, "shadow_len", KAP, LAM, gfun, (0, 5), noise=0.01, seed=3, dt=1e-3, drive=0.05, t_eval=[5])
RN2 = tm.run(n, "shadow_len", KAP, LAM, gfun, (0, 5), noise=0.01, seed=3, dt=1e-3, drive=0.05, t_eval=[5])
RN3 = tm.run(n, "shadow_len", KAP, LAM, gfun, (0, 5), noise=0.01, seed=4, dt=1e-3, drive=0.05, t_eval=[5])
check("G5", "run with gain varying in time, drive and fixed-seed noise is reproducible and seed-dependent",
      np.array_equal(RN1["e"], RN2["e"]) and not np.array_equal(RN1["e"], RN3["e"]) and np.all(np.isfinite(RN1["e"])),
      f"seed 3 twice identical; seed 4 differs by {np.max(np.abs(RN1['e']-RN3['e'])):.1e}")
TL = TS[("shadow_len", 12)]; gl2 = 1.5 * gS[("shadow_len", 12)]
egl, _ = tm.greatest_rest(12, gl2, KAP, LAM, "shadow_len", T=TL)
RS = tm.run(12, "shadow_len", KAP, LAM, gl2, (0, 400), sigma0=np.ones(12), t_eval=[400], T=TL)
check("G6", "Shadow (len): run from the top ends at the greatest resting state",
      np.max(np.abs(RS["e"][-1] - egl)) < 1e-5, f"{np.max(np.abs(RS['e'][-1]-egl)):.1e}", "1e-5")


def own_field(K, a, area, kappa, lam, gam, tau):
    """Own statement of the records' law (WholeSystemFlow.field with countSys, famPatch): the reply
    matrix R[k, x] = K[x, k] area_k / feed_k carries the sent-back amount per unit of surface,
    clamp01(store_k) * arrivals_k, to place x."""
    feed = a @ K
    R = (K * (area / feed)[None, :]).T          # (n, P)
    Pn = len(a)
    def f(z):
        e = z[:Pn]; sg = z[Pn:]
        Iv = ((a * e) @ K) / area
        cl = np.minimum(np.maximum(sg, 0.0), 1.0)
        back = cl * Iv
        b = np.maximum(back @ R, 0.0)
        return np.concatenate([tau * (gam * b / (1.0 + b) - e), kappa * (1.0 - cl) * Iv - lam * sg])
    return f


def rk4(f, z, Tend, h):
    for _ in range(int(round(Tend / h))):
        k1 = f(z); k2 = f(z + h / 2 * k1); k3 = f(z + h / 2 * k2); k4 = f(z + h * k3)
        z = z + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return z


rngG = np.random.default_rng(11)
worstG = []
for (nG, kind) in ((6, "two"), (8, "shadow_len")):
    TG = tm.Trunk(nG, kind, KAP, LAM); PG = len(TG.a)
    tauG = rngG.uniform(0.3, 2.5, PG); e0 = rngG.uniform(0, 3.4, PG); s0 = rngG.uniform(0, 1, nG)
    fG = own_field(TG.K, TG.a, TG.area, KAP, LAM, 3.4, tauG)
    for s_start, Tend in ((s0, 3.0), (s0 + 0.8, 1.0)):
        RG = tm.run(nG, kind, KAP, LAM, 3.4, (0, Tend), e0=e0, sigma0=s_start, tau=tauG, t_eval=[0.5, Tend], T=TG,
                    rtol=1e-11, atol=1e-13)
        z05 = rk4(fG, np.concatenate([e0, s_start]), 0.5, 2.5e-4)   # small step: the clamp at one is a kink
        zT = rk4(fG, z05, Tend - 0.5, 2.5e-4)
        worstG.append(max(np.max(np.abs(z05[:PG] - RG["e"][0])), np.max(np.abs(z05[PG:] - RG["sigma"][0])),
                          np.max(np.abs(zT[:PG] - RG["e"][1])), np.max(np.abs(zT[PG:] - RG["sigma"][1]))))
check("G7", "run() with unequal place rates (0.3..2.5) agrees with an independent fixed-step RK4 of the records' law (two points n=6, length-even n=8, stores inside and above one)",
      max(worstG) < 1e-8, "worst |difference| per case: " + ", ".join(f"{x:.1e}" for x in worstG), "1e-8")

print(f"runtime {time.time()-T0:.1f} s")
print(f"SUMMARY trunk: {sum(RES)}/{len(RES)} checks passed")
sys.exit(0 if all(RES) else 1)
