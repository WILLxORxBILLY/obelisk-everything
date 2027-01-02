"""
track5_verify.py -- T5 (Track 5): predictive sufficiency of the boundary summary on the records'
trunk, and whether disagreement between coarse descriptions warns of the switch.

Checked numbers show the arithmetic is right; they do not show that any model here is Will's
theory.  Everything here is candidate mathematics; nothing is adopted.

The trunk is the records' model: amounts sent by places, stores per unit of surface, a reply
shared out.  It is an instrument fixture resting on choices Will accepted for the formal records
(W-097, W-098) plus encodings that are not his (the store law, the answer law with its gain, the
shared-out reply, the Shadow landing profiles).  Every theorem here is a fact about that fixture.
Picture: AMOUNTS sent by the places outside the cone; each place's sending LANDS on the surface
bands (two points, or a Shadow profile) and the bands REPLY; each place MOVES by relaxation toward
its answer (the records' answer law); the cone lands and replies.  "Shadow" is the agents' reading
of a what-if of Will's (2026-11-10), not a ruling; it departs from W-100's "reach two points on the
cone" and from the even split of W-098, which the two-points landing encodes.

Final script, revised after independent review (FIN/reviews/t5_review.md, premise_C_review.md).
Uses trunk_model.py, track5_lib.py and track5_exp.py from its own folder only.
Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track5_verify.py
"""
import math, os, sys, time, warnings
from fractions import Fraction as Fr
import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import track5_lib as L          # noqa: E402
import track5_exp as X          # noqa: E402
tm = L.tm
T0 = time.time()
NPASS = 0; NTOT = 0


def check(cid, what, ok, detail, tol):
    global NPASS, NTOT
    NTOT += 1; NPASS += bool(ok)
    print("[%s] %s: %s (%s, tol=%s)" % (cid, what, "PASS" if ok else "FAIL", detail, tol), flush=True)


def neg(cid, claim, counter, ok=True):
    global NPASS, NTOT
    NTOT += 1; NPASS += bool(ok)
    print("[%s-NEG] the claim '%s' is false; counterexample %s: %s" % (
        cid, claim, counter, "CONFIRMED" if ok else "NOT CONFIRMED"), flush=True)


KAPPA, LAM = 1.0, 0.75
SET = {}
for kind, n in (("shadow_len", 24), ("shadow_angle", 24), ("two", 24),
                ("shadow_len", 48), ("shadow_angle", 48), ("two", 48)):
    SET[(kind, n)] = L.Setup(n, kind, KAPPA, LAM)

# =============================================================== P0: the map of the switch
print("=== P0: resting states against the gain (uptake 1, loss 0.75)", flush=True)
# silence: linear part
for kind in ("shadow_len", "shadow_angle", "two"):
    S = SET[(kind, 24)]
    J = S.Zjac(np.zeros(S.n), np.zeros(S.n), 4.0, 1.0, 0.0)
    w = np.sort(np.real(np.linalg.eigvals(J)))
    target = np.sort(np.r_[np.full(S.n, -1.0), np.full(S.n, -LAM)])
    check("P0-SIL-" + kind, "silence: the summary's linear part has values exactly -tau (n times) and -lambda (n times), so silence is stable at every gain with no drive",
          np.max(np.abs(w - target)) < 1e-6, "max dev %.1e at gain 4" % np.max(np.abs(w - target)), "1e-6")
S = SET[("shadow_len", 24)]; P, n = S.P, S.n
z0 = np.zeros(P + n); Jf = np.empty((P + n, P + n)); h = 1e-6
for k in range(P + n):
    zp = z0.copy(); zp[k] += h; zm = z0.copy(); zm[k] -= h
    dep, dsp = S.full_drift(zp[None, :P], zp[None, P:], 4.0, np.ones(P), 0.0)
    dem, dsm = S.full_drift(zm[None, :P], zm[None, P:], 4.0, np.ones(P), 0.0)
    Jf[:, k] = (np.r_[dep[0], dsp[0]] - np.r_[dem[0], dsm[0]]) / (2 * h)
wf = np.sort(np.real(np.linalg.eigvals(Jf)))
tf = np.sort(np.r_[np.full(P, -1.0), np.full(n, -LAM)])
check("P0-SIL-full", "silence, full state (n=24, length-even): values -tau (P=300 times) and -lambda (24 times)",
      np.max(np.abs(wf - tf)) < 1e-6, "max dev %.1e" % np.max(np.abs(wf - tf)), "1e-6")
# silence at much larger gains (review: gain 1e4), summary law
S = SET[("shadow_len", 24)]
devs = []
for g in (0.5, 30.0, 1e4):
    J = S.Zjac(np.zeros(S.n), np.zeros(S.n), g, 1.0, 0.0)
    w = np.sort(np.real(np.linalg.eigvals(J)))
    devs.append(np.max(np.abs(w - np.sort(np.r_[np.full(S.n, -1.0), np.full(S.n, -LAM)]))))
check("P0-SIL-GAINS", "silence (length-even, n=24): the same values -tau and -lambda at gains 0.5, 30 and 1e4 (the linear part does not involve the gain)",
      max(devs) < 1e-6, "max dev %s" % ", ".join("%.1e" % v for v in devs), "1e-6")

FOLDS = {}
t_p0 = time.time()
for key in (("shadow_len", 24), ("shadow_angle", 24), ("shadow_len", 48), ("shadow_angle", 48),
            ("two", 24), ("two", 48)):
    kind, n = key; S = SET[key]
    for d in (0.0, 0.01):
        br, segs = X.branch_map(S, d, max_steps=40000)
        fl = X.fold_list(S, d, br, segs)
        FOLDS[(kind, n, d)] = (br, segs, fl)
        txt = "; ".join("%s %.4f->%.4f" % ("stable" if s[0] else "unstable", s[1], s[2]) for s in segs)
        print("    %-12s n=%2d drive=%.2f  folds at %s   [%s]" % (
            kind, n, d, ", ".join("%.5f" % f["g"] for f in fl), txt), flush=True)
print("    (continuation time %.1fs)" % (time.time() - t_p0), flush=True)

GSTAR = {}
for key in (("shadow_len", 24), ("shadow_angle", 24), ("shadow_len", 48), ("shadow_angle", 48),
            ("two", 24), ("two", 48)):
    kind, n = key
    g, _ = tm.least_gain(n, KAPPA, LAM, kind, tol=1e-8, T=SET[key].T)
    GSTAR[key] = g
for key in (("shadow_len", 24), ("shadow_angle", 24), ("shadow_len", 48), ("shadow_angle", 48)):
    kind, n = key
    br, segs, fl = FOLDS[(kind, n, 0.0)]
    mx = [b[3] for b in br]
    ok = (len(fl) == 1 and abs(fl[0]["g"] - GSTAR[key]) < 1e-5 and segs[0][0] and not segs[1][0]
          and br[-1][0] > 8.9 and mx[-1] < mx[segs[1][3]])
    check("P0-MAP-%s-%d" % (kind, n), "no drive: one fold, at the least gain found independently by bisection (F0's least_gain); lit branch stable above it, middle branch unstable and fading as the gain grows",
          ok, "fold %.6f vs least gain %.6f; middle max sending %.3f at fold -> %.3f at gain %.1f" % (
              fl[0]["g"], GSTAR[key], mx[segs[1][3]], mx[-1], br[-1][0]), "1e-5")
    br, segs, fl = FOLDS[(kind, n, 0.01)]
    gs = sorted(f["g"] for f in fl)
    ok = len(fl) == 2 and gs[0] < GSTAR[key] < gs[1]
    check("P0-DRIVE-%s-%d" % (kind, n), "drive 0.01: an S of two folds, lit-to-low below the no-drive least gain and low-to-lit above it",
          ok, "down fold %.5f < %.5f < up fold %.5f" % (gs[0], GSTAR[key], gs[1]), "exact order")

# review F7 / mutant M4: the claimed fold constants are pinned against numbers computed outside
# this code.  n = 24 Shadow: the reviewer's independent extended-Newton (fsolve, own Jacobian) and
# monotone-iteration bisection (checks/t5_independent.log, C4); two points: the reviewer's own
# pseudo-arclength continuation in log coordinates (checks/t5_independent_b.log, B1, turning
# points, 4 decimals).  n = 48 Shadow: the original run's printed values (a regression pin only).
PIN_IND = {("shadow_len", 24, 0.0): ([2.943289], 1e-6), ("shadow_angle", 24, 0.0): ([2.921087], 1e-6),
           ("shadow_len", 24, 0.01): ([2.89502, 4.92661], 1e-5), ("shadow_angle", 24, 0.01): ([2.87241, 4.89739], 1e-5),
           ("two", 24, 0.0): ([3.0136, 3.4076, 3.3806, 3.6131, 3.1705, 4.1942, 2.7025], 1.5e-4),
           ("two", 48, 0.0): ([3.0131, 3.4094, 3.4038, 3.4826, 3.3585, 3.6034, 3.2487, 3.7979, 3.0845,
                               4.1413, 2.8552, 4.9272, 2.4990], 1.5e-4)}
PIN_REG = {("shadow_len", 48, 0.0): ([2.94172], 1e-5), ("shadow_angle", 48, 0.0): ([2.91940], 1e-5),
           ("shadow_len", 48, 0.01): ([2.89344, 4.92307], 1e-5), ("shadow_angle", 48, 0.01): ([2.87071, 4.89384], 1e-5)}
for lab, PIN in (("P0-PIN-IND", PIN_IND), ("P0-PIN-REG", PIN_REG)):
    worst = 0.0; okp = True; txt = []
    for key, (vals, tol) in PIN.items():
        got = [f["g"] for f in FOLDS[key][2]]
        if len(got) != len(vals):
            okp = False; txt.append("%s/%d/%.2f: %d folds vs %d" % (key[0], key[1], key[2], len(got), len(vals))); continue
        dv = max(abs(a - b) for a, b in zip(got, vals)); worst = max(worst, dv / tol)
        okp = okp and dv < tol
    check(lab, ("every fold of the map equals the independently computed value (Shadow n=24 by the reviewer's extended Newton and bisection; two points n=24 and 48 by the reviewer's own continuation)"
                if lab.endswith("IND") else "the n=48 Shadow folds equal the original run's printed values (regression pin, not independent)"),
          okp, "%d fold lists; worst difference / tolerance %.2f%s" % (len(PIN), worst, ("; " + "; ".join(txt)) if txt else ""),
          "1e-6 (7-digit values), 1e-5 (5 decimals), 1.5e-4 (unrefined 4-decimal turning points)")

for n in (24, 48):
    br, segs, fl = FOLDS[("two", n, 0.0)]
    gl = min(f["g"] for f in fl)
    nst = sum(1 for s in segs if s[0])
    ok = abs(gl - GSTAR[("two", n)]) < 1e-5 and len(fl) >= 3 and abs(fl[0]["g"] - 3.013) < 0.002
    check("P0-TWO-%d" % n, "two points, no drive: the branch snakes; first fold (spread lit state ends) near 3.013, lowest fold = least gain; several stable lit states coexist",
          ok, "first fold %.5f, lowest %.6f vs least gain %.6f, %d folds, %d stable segments" % (
              fl[0]["g"], gl, GSTAR[("two", n)], len(fl), nst), "1e-5 (lowest), 0.002 (first)")

# stability: Perron root of the resting map vs eigenvalues of the summary's law
agree = 0; tot = 0
for key, val in FOLDS.items():
    kind, n, d = key
    S = SET[(kind, n)]
    br = val[0]
    for k in range(0, len(br), max(1, len(br) // 40)):
        g, A, pr, _ = br[k]
        if abs(pr - 1) < 1e-3:
            continue
        J = S.Zjac(A, S.rest_sigma(A), g, 1.0, d)
        mr = np.max(np.real(np.linalg.eigvals(J)))
        tot += 1; agree += ((pr < 1) == (mr < 0))
check("P0-STAB", "a resting state is stable in time (every value of the summary's linear part negative) exactly when the resting map's Perron root is below one, at every sampled branch point",
      agree == tot, "%d/%d sampled points agree" % (agree, tot), "all")

# the full spectrum = summary spectrum + {-tau} (P1 corollary)
S = SET[("shadow_len", 24)]; P, n = S.P, S.n
A, e, s = X.lit_rest(S, 3.5)
z0 = np.r_[e, s]; Jf = np.empty((P + n, P + n)); h = 1e-6
for k in range(P + n):
    zp = z0.copy(); zp[k] += h; zm = z0.copy(); zm[k] -= h
    dep, dsp = S.full_drift(zp[None, :P], zp[None, P:], 3.5, np.ones(P), 0.0)
    dem, dsm = S.full_drift(zm[None, :P], zm[None, P:], 3.5, np.ones(P), 0.0)
    Jf[:, k] = (np.r_[dep[0], dsp[0]] - np.r_[dem[0], dsm[0]]) / (2 * h)
wf = np.linalg.eigvals(Jf); wz = np.linalg.eigvals(S.Zjac(A, s, 3.5, 1.0, 0.0))
match = max(np.min(np.abs(wf - z)) for z in wz)
nm1 = int(np.sum(np.abs(wf + 1.0) < 1e-6))
check("P0-SPEC", "lit rest (n=24, length-even, gain 3.5): the full state's values are the summary's 2n values plus -tau repeated P-n times",
      match < 1e-5 and nm1 >= P - n, "worst summary value unmatched by %.1e; %d values at -1 (P-n=%d)" % (match, nm1, P - n), "1e-5")


# slow passage through the folds (summary law, no noise)
def zsweep(S, A0, s0, g0, rate, d, Yc, upward, dt=0.05):
    A = A0.copy(); s = s0.copy(); t = 0.0; tmax = 3.0 / abs(rate)
    f = lambda A, s, t: S.Z_drift(A, s, g0 + rate * t, 1.0, d)
    while t < tmax:
        k1 = f(A, s, t); k2 = f(A + .5 * dt * k1[0], s + .5 * dt * k1[1], t + .5 * dt)
        k3 = f(A + .5 * dt * k2[0], s + .5 * dt * k2[1], t + .5 * dt); k4 = f(A + dt * k3[0], s + dt * k3[1], t + dt)
        A = A + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0]); s = s + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
        t += dt
        Y = A.sum()
        if (upward and Y > Yc) or ((not upward) and Y < Yc):
            return g0 + rate * t
    return np.nan


S = SET[("shadow_len", 24)]
P23 = 2.0 / 3.0
for d, tr in ((0.0, "down"), (0.01, "up"), (0.01, "down")):
    fl = FOLDS[("shadow_len", 24, d)][2]
    spec = X.make_spec(S, tr, fl, d)
    A0 = (spec["start_e"] * S.a) @ S.K
    dl = []
    for rate in (4e-3, 1e-3, 2.5e-4):
        gj = zsweep(S, A0, spec["start_s"], spec["g_start"], spec["direction"] * rate, d, spec["Yc"], spec["upward"])
        dl.append(abs(gj - spec["g_fold"]))
    r1, r2 = dl[0] / dl[1], dl[1] / dl[2]
    p1, p2 = math.log(r1) / math.log(4), math.log(r2) / math.log(4)
    ok_old = 2.2 < r1 < 2.75 and 2.2 < r2 < 2.75 and abs(r2 - 4 ** P23) <= abs(r1 - 4 ** P23) + 0.02
    # strengthened after review (F7 / mutant M3): the local exponents themselves are tested.  Up
    # sweep: both within 0.01 of 2/3.  Down sweeps (slower convergence, from below): increasing,
    # strictly closer to 2/3 at the slower pair, and within 0.04 of it.
    if tr == "up":
        ok_new = abs(p1 - P23) < 0.01 and abs(p2 - P23) < 0.01
        tol = "ratios in (2.2, 2.75); local exponents both within 0.01 of 2/3"
    else:
        ok_new = p2 > p1 and abs(p2 - P23) < abs(p1 - P23) and abs(p2 - P23) < 0.04
        tol = "ratios in (2.2, 2.75); local exponents increasing, strictly closer to 2/3, last within 0.04"
    check("P0-PASS-%s-%.2f" % (tr, d), "slow sweep, no noise (length-even, n=24): the jump comes after the fold, delayed in gain like (rate)^(2/3)",
          ok_old and ok_new, "delays %.4f, %.4f, %.4f at rates 4e-3, 1e-3, 2.5e-4; ratios %.3f, %.3f vs 4^(2/3)=%.3f; local exponents %.4f, %.4f" % (
              dl[0], dl[1], dl[2], r1, r2, 4 ** P23, p1, p2), tol)
# silence stays silent under any up-sweep with no drive and no noise
A = np.zeros(S.n); s = np.zeros(S.n); mxY = 0.0
for k in range(4000):
    dA, ds = S.Z_drift(A, s, 2.0 + 6.0 * k / 4000, 1.0, 0.0)
    A = A + 0.05 * dA; s = s + 0.05 * ds; mxY = max(mxY, abs(A.sum()))
check("P0-INV", "no drive, no noise: an up-sweep of the gain from 2 to 8 starting at silence never leaves silence (no upward transition exists)",
      mxY == 0.0, "max total sending %.1e" % mxY, "exactly 0")
# with noise, silence can be left at high gain (noise-induced ignition), not at low gain
S = SET[("shadow_len", 24)]; P = S.P
res = {}
for g in (3.2, 6.0):
    e, s, As = L.em_path(S, np.zeros((16, P)), np.zeros((16, S.n)), lambda t, g=g: g, 150.0, 0.02,
                         np.ones(P), 0.0, 0.3, 77)
    res[g] = float(np.mean(As[-1].sum(1) > 0.5 * X.lit_rest(S, g)[0].sum()))
check("P0-NOISE", "no drive, noise 0.3: from silence some runs ignite within 150 time units at gain 6 (middle branch near silence) but not at gain 3.2",
      res[6.0] > 0 and res[3.2] == 0, "lit fraction %.2f at gain 6, %.2f at gain 3.2 (16 runs each)" % (res[6.0], res[3.2]), "fractions")

# =============================================================== P1: closure
print("=== P1: closure of Z = (arrivals per band, store per band)", flush=True)
for kind in ("shadow_len", "two"):
    S = SET[(kind, 24)]; P, n = S.P, S.n
    rng = np.random.default_rng(3)
    A0, e0, s0 = X.lit_rest(S, 3.4)
    e0 = e0 * np.exp(0.3 * rng.standard_normal(P)); s0 = np.clip(s0 * 0.8, 0, 1)
    drv = 0.02 * rng.random(P)
    g_t = lambda t: 3.4 + 0.3 * math.sin(0.5 * t)
    dt = 0.01; m = 1500
    e = e0[None, :].copy(); s = s0[None, :].copy(); Az = (e0 * S.a) @ S.K; sz = s0.copy()
    worst = 0.0
    for k in range(m):
        t = k * dt
        def fF(e, s, t): return S.full_drift(e, s, g_t(t), np.ones(P), drv)
        def fZ(A, s, t): return S.Z_drift(A, s, g_t(t), 1.0, drv)
        k1 = fF(e, s, t); k2 = fF(e + .5 * dt * k1[0], s + .5 * dt * k1[1], t + .5 * dt)
        k3 = fF(e + .5 * dt * k2[0], s + .5 * dt * k2[1], t + .5 * dt); k4 = fF(e + dt * k3[0], s + dt * k3[1], t + dt)
        e = e + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0]); s = s + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
        q1 = fZ(Az, sz, t); q2 = fZ(Az + .5 * dt * q1[0], sz + .5 * dt * q1[1], t + .5 * dt)
        q3 = fZ(Az + .5 * dt * q2[0], sz + .5 * dt * q2[1], t + .5 * dt); q4 = fZ(Az + dt * q3[0], sz + dt * q3[1], t + dt)
        Az = Az + dt / 6 * (q1[0] + 2 * q2[0] + 2 * q3[0] + q4[0]); sz = sz + dt / 6 * (q1[1] + 2 * q2[1] + 2 * q3[1] + q4[1])
        if k % 50 == 0 or k == m - 1:
            Af = (e[0] * S.a) @ S.K
            worst = max(worst, np.max(np.abs(Af - Az)) / np.max(np.abs(Af)), np.max(np.abs(s[0] - sz)))
    check("P1-CLOSE-" + kind, "equal place rates, gain varying in time, uneven drive: the closed law of Z alone reproduces the full system's Z",
          worst < 1e-10, "max relative difference %.1e over 15 time units" % worst, "1e-10 (rounding)")

# exact rational check of the closure identity and of the rate formula (n = 4, two points)
S4 = L.Setup(4, "two", KAPPA, LAM)
K4 = [[Fr(float(x)) for x in row] for row in S4.K]; a4 = [Fr(float(x)) for x in S4.a]
P4, n4 = len(a4), 4
kv = [Fr(float(x)) for x in S4.N[:, 0]]           # a kernel direction (floats, made exact below)
# project exactly onto ker K^T: kv <- kv - K (K^T K)^-1 K^T kv, in rationals
KtK = [[sum(K4[x][i] * K4[x][j] for x in range(P4)) for j in range(n4)] for i in range(n4)]
Ktv = [sum(K4[x][i] * kv[x] for x in range(P4)) for i in range(n4)]


def solve_exact(M, b):
    m = len(b); Mx = [row[:] + [b[i]] for i, row in enumerate(M)]
    for c in range(m):
        p = next(r for r in range(c, m) if Mx[r][c] != 0); Mx[c], Mx[p] = Mx[p], Mx[c]
        for r in range(m):
            if r != c and Mx[r][c] != 0:
                f = Mx[r][c] / Mx[c][c]; Mx[r] = [Mx[r][j] - f * Mx[c][j] for j in range(m + 1)]
    return [Mx[i][m] / Mx[i][i] for i in range(m)]


cc = solve_exact(KtK, Ktv)
du = [kv[x] - sum(K4[x][i] * cc[i] for i in range(n4)) for x in range(P4)]
ker_ok = all(sum(K4[x][i] * du[x] for x in range(P4)) == 0 for i in range(n4))
e1 = [Fr(1, 3) + Fr(x, 17) for x in range(P4)]
e2 = [e1[x] + du[x] / a4[x] / 50 for x in range(P4)]
bq = [Fr(1, 5) + Fr(x, 11) for x in range(P4)]      # any common reply value per place
phi = [b / (1 + b) for b in bq]
g4 = Fr(7, 2)


def dA_exact(e, tau):
    de = [tau[x] * (g4 * phi[x] - e[x]) for x in range(P4)]
    return [sum(K4[x][i] * a4[x] * de[x] for x in range(P4)) for i in range(n4)]


tau_eq = [Fr(1)] * P4
A1 = [sum(K4[x][i] * a4[x] * e1[x] for x in range(P4)) for i in range(n4)]
closed = [g4 * sum(K4[x][i] * a4[x] * phi[x] for x in range(P4)) - A1[i] for i in range(n4)]
eq_ok = dA_exact(e1, tau_eq) == dA_exact(e2, tau_eq) == closed
tau_un = [Fr(1) + Fr(x % 3, 7) for x in range(P4)]
tbar = Fr(-1, 30)                                      # any constant: K^T du = 0 removes it
lhs = [p - q for p, q in zip(dA_exact(e1, tau_un), dA_exact(e2, tau_un))]
rhs = [-sum(K4[x][i] * (tau_un[x] - tbar) * a4[x] * (e1[x] - e2[x]) for x in range(P4)) for i in range(n4)]
check("P1-EXACT", "exact rationals (n=4, two points, a hidden direction made exact): equal rates give identical dA/dt for two states with the same Z, equal to the closed law; unequal rates give a difference of exactly -K^T[(tau - c)(u1 - u2)] for an arbitrary constant c",
      ker_ok and eq_ok and lhs == rhs and any(v != 0 for v in lhs), "K^T du = 0 exactly: %s; equal-rate identity: %s; unequal-rate formula: %s; difference nonzero: %s" % (
          ker_ok, eq_ok, lhs == rhs, any(v != 0 for v in lhs)), "exact equality")

S = SET[("shadow_len", 24)]; P, n = S.P, S.n
A0, em0, sm0 = X.lit_rest(S, 3.4)
rng = np.random.default_rng(11)
pairs = []
for r in range(3):
    c = rng.standard_normal(S.N.shape[1]); du = S.N @ c
    du *= 0.6 * em0.min() / np.max(np.abs(du / S.a))
    pairs.append(em0 * np.exp(0.2 * rng.standard_normal(P)))
E1 = np.stack(pairs)
E2 = E1.copy()
for r in range(3):
    c = rng.standard_normal(S.N.shape[1]); du = S.N @ c
    du *= 0.6 * E1[r].min() / np.max(np.abs(du / S.a)); E2[r] = E1[r] + du / S.a
S0 = np.repeat((0.7 * sm0)[None, :], 3, 0)
zd = np.max(np.abs((E1 * S.a) @ S.K - (E2 * S.a) @ S.K))
As1, Ss1, e1f, s1f = L.rk4_full(S, E1, S0, 3.4, 12.0, 0.01, np.ones(P), 0.0, stride=100)
As2, Ss2, e2f, s2f = L.rk4_full(S, E2, S0, 3.4, 12.0, 0.01, np.ones(P), 0.0, stride=100)
sepZ = max(np.max(np.abs(As1 - As2)) / np.max(np.abs(As1)), np.max(np.abs(Ss1 - Ss2)))
check("P1-PAIR", "equal rates: three pairs of full states with equal Z and different hidden parts have identical futures of Z",
      zd < 1e-15 and sepZ < 1e-12, "initial Z difference %.1e, largest later difference %.1e over 12 time units" % (zd, sepZ), "1e-12")
h1 = ((e1f * S.a) @ S.N); h2 = ((e2f * S.a) @ S.N); h10 = (E1 * S.a) @ S.N; h20 = (E2 * S.a) @ S.N
rat = np.linalg.norm(h1 - h2, axis=1) / np.linalg.norm(h10 - h20, axis=1)
check("P1-DECAY", "equal rates: the difference of the hidden parts decays exactly like exp(-tau t) and never acts back",
      np.max(np.abs(rat / math.exp(-12.0) - 1)) < 1e-8, "ratio at t=12 / exp(-12) - 1 = %.1e" % np.max(np.abs(rat / math.exp(-12.0) - 1)), "1e-8 (RK4)")

# unequal rates: separation grows with the spread
xi = np.random.default_rng(21).uniform(-1, 1, P)
seps = []
for sp in (0.0, 0.025, 0.05, 0.1, 0.2, 0.4):
    tau = 1.0 + sp * xi
    a1, _, _, _ = L.rk4_full(S, E1[:1], S0[:1], 3.4, 10.0, 0.01, tau, 0.0, stride=50)
    a2, _, _, _ = L.rk4_full(S, E2[:1], S0[:1], 3.4, 10.0, 0.01, tau, 0.0, stride=50)
    seps.append(np.max(np.abs(a1 - a2)) / np.max(np.abs(a1)))
lin = seps[2] / seps[1]
check("P1-UNEQ", "unequal rates (tau = 1 + s xi): futures of Z from equal-Z pairs separate, by an amount proportional to the spread s for small s (first order only; not proved beyond it)",
      seps[0] < 1e-12 and 1.9 < lin < 2.1 and all(np.diff(seps) > 0),
      "max relative separation over 10 time units for s=0,0.025,0.05,0.1,0.2,0.4: %s; ratio s=0.05/0.025: %.3f" % (
          ", ".join("%.2e" % v for v in seps), lin), "s=0 below 1e-12; ratio in (1.9, 2.1)")
tau = 1.0 + 0.2 * xi
d1, _ = S.full_drift(E1[:1], S0[:1], 3.4, tau, 0.0); d2, _ = S.full_drift(E2[:1], S0[:1], 3.4, tau, 0.0)
lhs = ((d1 - d2) * S.a) @ S.K
rhs = -(((E1[:1] - E2[:1]) * S.a * (tau - tau.mean())) @ S.K)
check("P1-RATE", "unequal rates: at the start the summary's rates differ by exactly -K^T[(tau - mean tau)(u1 - u2)], u = a e",
      np.max(np.abs(lhs - rhs)) < 1e-14 * max(1, np.max(np.abs(lhs))) + 1e-16, "max |difference| %.1e (size %.1e)" % (np.max(np.abs(lhs - rhs)), np.max(np.abs(lhs))), "1e-14 relative")

# the saddle: equal Z, the hidden part alone decides the fate when rates are unequal
Am, em, sm = X.middle_rest(S, 3.2)
J = S.Zjac(Am, sm, 3.2, 1.0, 0.0)
wv, VL = np.linalg.eig(J.T); kk = np.argmax(wv.real); lA = np.real(VL[:, kk])[:n]
tau_u = np.exp(0.5 * np.random.default_rng(7).standard_normal(P))
gvec = -(S.N.T @ (tau_u * (S.K @ lA))); du = S.N @ gvec
du *= 0.6 * em.min() / np.max(np.abs(du / S.a))
E3 = np.stack([em, em + du / S.a, em - du / S.a]); S3 = np.repeat(sm[None, :], 3, 0)
aq, _, _, _ = L.rk4_full(S, E3, S3, 3.2, 80.0, 0.02, np.ones(P), 0.0, stride=250)
au, _, _, _ = L.rk4_full(S, E3, S3, 3.2, 80.0, 0.02, tau_u, 0.0, stride=250)
Yq = aq.sum(2); Yu = au.sum(2)
ok = (np.max(np.abs(Yq - Am.sum())) < 1e-8 and Yu[-1, 1] < 0.01 and Yu[-1, 2] > 0.4 and abs(Yu[-1, 0] - Am.sum()) < 1e-6)
check("P1-SADDLE", "at the middle resting state (length-even, n=24, gain 3.2, total %.4f): three states with the same Z; equal rates: all three stay put for 80 time units; unequal rates: the hidden part alone sends one dark and one lit" % Am.sum(),
      ok, "equal: max drift %.1e; unequal: totals at t=80 are %.4f (unchanged), %.4f (dark), %.4f (lit); smallest sending %.3f" % (
          np.max(np.abs(Yq - Am.sum())), Yu[-1, 0], Yu[-1, 1], Yu[-1, 2], E3.min()), "1e-8; dark < 0.01; lit > 0.4")

# two rate groups: (A^(1), A^(2), sigma) closes
grp = (np.random.default_rng(31).random(P) < 0.5)
tau2 = np.where(grp, 0.5, 2.0)
M2 = np.hstack([S.K * grp[:, None], S.K * (~grp)[:, None]])
U2, sv2, _ = np.linalg.svd(M2, full_matrices=True); r2 = int(np.sum(sv2 > 1e-12 * sv2[0])); N2 = U2[:, r2:]
du2 = N2 @ np.random.default_rng(32).standard_normal(N2.shape[1]); du2 *= 0.6 * E1[0].min() / np.max(np.abs(du2 / S.a))
du1 = S.N @ np.random.default_rng(33).standard_normal(S.N.shape[1]); du1 *= 0.6 * E1[0].min() / np.max(np.abs(du1 / S.a))
Eg = np.stack([E1[0], E1[0] + du2 / S.a, E1[0] + du1 / S.a]); Sg = np.repeat(S0[:1], 3, 0)
ag, _, _, _ = L.rk4_full(S, Eg, Sg, 3.4, 10.0, 0.01, tau2, 0.0, stride=50)
s_same = np.max(np.abs(ag[:, 0] - ag[:, 1])) / np.max(np.abs(ag[:, 0]))
s_diff = np.max(np.abs(ag[:, 0] - ag[:, 2])) / np.max(np.abs(ag[:, 0]))
check("P1-MULTI", "two rate groups (0.5 and 2): the per-group summaries (A^(1), A^(2), sigma) close: equal per-group summaries give identical futures, equal Z alone does not",
      s_same < 1e-12 and s_diff > 1e-4, "separation %.1e with equal per-group summaries, %.1e with equal Z only" % (s_same, s_diff), "1e-12 vs > 1e-4")

# fast places: the stores alone suffice, with error ~ 1/tau, for sendings with every component
# positive (review F1); fails at zero sending and is not uniform near it
A0l, e0l, s0l = X.lit_rest(S, 3.4)
Ef = np.stack([e0l * 1.4, e0l * 0.6]); Sf = np.repeat((0.8 * s0l)[None, :], 2, 0)
sepf = []
for tf in (10.0, 20.0, 40.0, 80.0, 160.0):
    dtf = min(0.01, 0.5 / tf)
    _, Ssf, _, _ = L.rk4_full(S, Ef, Sf, 3.4, 4.0, dtf, np.full(P, tf), 0.0, stride=int(round(0.05 / dtf)))
    tt = np.arange(Ssf.shape[0]) * 0.05
    sepf.append(np.max(np.abs(Ssf[tt >= 0.5, 0] - Ssf[tt >= 0.5, 1])))
rr = [sepf[i] / sepf[i + 1] for i in range(4)]
check("P1-FAST", "fast places (rate tau, equal), sendings with every component positive (here the lit sendings x 1.4 and x 0.6): two states with the same stores have store futures (t >= 0.5) that differ by O(1/tau) as tau grows",
      all(np.diff(rr) > 0) and 1.9 < rr[-1] < 2.1, "store separations at tau=10,20,40,80,160: %s; ratios per doubling %s" % (
          ", ".join("%.2e" % v for v in sepf), ", ".join("%.3f" % x for x in rr)), "ratios rising toward 2, last in (1.9, 2.1) (asymptotic order 1/tau)")
Ez = np.stack([e0l, np.zeros(P), 1e-8 * e0l]); Sz = np.repeat((0.8 * s0l)[None, :], 3, 0)
sz0, szs = [], []
for tf in (10.0, 40.0, 160.0):
    dtf = min(0.01, 0.5 / tf)
    _, Ssz, _, _ = L.rk4_full(S, Ez, Sz, 3.4, 4.0, dtf, np.full(P, tf), 0.0, stride=int(round(0.05 / dtf)))
    tt = np.arange(Ssz.shape[0]) * 0.05
    sz0.append(np.max(np.abs(Ssz[tt >= 0.5, 0] - Ssz[tt >= 0.5, 1])))
    szs.append(np.max(np.abs(Ssz[tt >= 0.5, 0] - Ssz[tt >= 0.5, 2])))
neg("P1-FAST", "with fast places the stores alone are sufficient up to O(1/tau), for every state",
    "the same stores with the lit sendings and with every sending zero: store separations %s at tau = 10, 40, 160 (no decay; zero sending is a resting state of the fast law, so that state stays dark while its stores fade)" % (
        ", ".join("%.3f" % v for v in sz0)),
    ok=min(sz0) > 0.2 and max(sz0) / min(sz0) < 1.05)
check("P1-FAST-SMALL", "near zero sending the O(1/tau) bound is not uniform: sendings at 1e-8 x lit escape only after a time of order log(1e8)/tau, so the separation stays large at tau = 10 and shrinks only for larger tau",
      szs[0] > 0.2 and szs[0] >= szs[1] > szs[2] and szs[2] < 0.2 * sz0[2], "store separations %s at tau = 10, 40, 160 (zero sending: %s)" % (
          ", ".join("%.4e" % v for v in szs), ", ".join("%.4f" % v for v in sz0)), "> 0.2 at tau 10; not increasing, and strictly smaller at tau 160; < 0.2 x the zero-sending separation at tau 160 (margins widened after the recheck: the first version passed by under 1%)")

# totals defeat: equal total sending and total store, different fates
A0l, e0l, s0l = X.lit_rest(S, 3.2)
found = None
for c in np.linspace(0.15, 0.95, 33):
    e1 = c * e0l; s1 = c * s0l
    q = (e1 * S.a).sum() / S.a.sum(); e2 = np.full(P, q)
    s2 = np.full(n, s1.sum() / n)
    a_, s_, _, _ = L.rk4_full(S, np.stack([e1, e2]), np.stack([s1, s2]), 3.2, 120.0, 0.05, np.ones(P), 0.0, stride=2400)
    Yend = a_[-1].sum(1)
    if (Yend[0] > 0.3) != (Yend[1] > 0.3):
        found = (c, Yend, (e1 * S.a).sum(), (e2 * S.a).sum(), s1.sum(), s2.sum()); break
ok = found is not None and abs(found[2] - found[3]) < 1e-14 and abs(found[4] - found[5]) < 1e-12
check("P1-TOT", "a pair with equal total sending and equal total store but different fates (lit vs dark at t=120): (total sending, total store) is not a sufficient summary in general (one counterexample at one gain; the scan stops at the first scale that separates)",
      ok, ("scale %.3f of the lit state vs a level state: totals %.6f/%.6f, stores %.6f/%.6f, totals at t=120: %.4f vs %.4f" % (
          found[0], found[2], found[3], found[4], found[5], found[1][0], found[1][1])) if found else "no pair found", "exact totals")

# with noise: common noise keeps equal-Z pairs equal (equal rates), separates them (unequal)
noiseZ = {}
for lab, tau in (("equal", np.ones(P)), ("unequal", np.exp(0.5 * np.random.default_rng(8).standard_normal(P)))):
    e1n, s1n, A1n = L.em_path(S, E1, S0, lambda t: 3.4, 10.0, 0.02, tau, 0.0, 0.05, 99)
    e2n, s2n, A2n = L.em_path(S, E2, S0, lambda t: 3.4, 10.0, 0.02, tau, 0.0, 0.05, 99)
    noiseZ[lab] = max(np.max(np.abs(A1n - A2n)) / np.max(np.abs(A1n)), np.max(np.abs(s1n - s2n)))
check("P1-NOISE", "noise 0.05 on every coordinate, the same noise draws for both members: equal-Z pairs keep identical Z paths when rates are equal, and separate when unequal",
      noiseZ["equal"] < 1e-12 and noiseZ["unequal"] > 1e-4, "max separation %.1e (equal) vs %.1e (unequal)" % (noiseZ["equal"], noiseZ["unequal"]), "1e-12 vs > 1e-4")


# which noise the theorem covers (review F5): a noise coefficient that is a function of Z keeps the
# closure; one that depends on the sendings themselves (so on the hidden part) breaks it
def em_coef(S, e0, s0, g, t_end, dt, noise, seed, coef):
    rng = np.random.default_rng(seed)
    e = e0.copy(); s = s0.copy(); M, P_ = e.shape; n_ = s.shape[1]; sq = math.sqrt(dt)
    As = [(e * S.a) @ S.K]; Ss = [s.copy()]
    for k in range(int(round(t_end / dt))):
        de, ds = S.full_drift(e, s, g, np.ones(P_), 0.0)
        xi = rng.standard_normal((M, P_ + n_))
        e = e + dt * de + noise * sq * xi[:, :P_] * coef(e, s); s = s + dt * ds + noise * sq * xi[:, P_:]
        As.append((e * S.a) @ S.K); Ss.append(s.copy())
    return np.array(As), np.array(Ss)


def coef_Z(e, s):
    A = (e * S.a) @ S.K; b = S.b_of(A, s, 0.0)
    return 1.0 + b / (1.0 + b)              # differs per place, but is a function of Z alone


def coef_E(e, s):
    return 1.0 + e                          # depends on the sendings, hence on the hidden part


sepc = {}
for lab, cf in (("Z", coef_Z), ("E", coef_E)):
    a1, s1 = em_coef(S, E1, S0, 3.4, 10.0, 0.02, 0.05, 99, cf)
    a2, s2 = em_coef(S, E2, S0, 3.4, 10.0, 0.02, 0.05, 99, cf)
    sepc[lab] = max(np.max(np.abs(a1 - a2)) / np.max(np.abs(a1)), np.max(np.abs(s1 - s2)))
check("P1-NOISE-Z", "equal rates, common draws, noise coefficient per place equal to 1 + answer(Z) (a function of Z only): equal-Z pairs keep identical Z paths, as the extended proof says",
      sepc["Z"] < 1e-12, "max separation %.1e" % sepc["Z"], "1e-12")
neg("P1-NOISE", "the closure holds under any noise",
    "equal rates, common draws, noise coefficient 1 + e on each place (it depends on the hidden part): equal-Z pairs separate by %.1e (against %.1e for Z-dependent noise)" % (sepc["E"], sepc["Z"]),
    ok=sepc["E"] > 1e-6 and sepc["E"] > 1e6 * max(sepc["Z"], 1e-18))

# =============================================================== P2: prediction with noise
print("=== P2: predicting the total sending Y and the lit indicator at a later time", flush=True)
S = SET[("shadow_len", 24)]; P = S.P
rng = np.random.default_rng(5)
zeta = rng.standard_normal(P)
REP = {}
for lab, tau in (("equal", np.ones(P)), ("spread 0.7", np.exp(0.7 * zeta)), ("spread 1.4", np.exp(1.4 * zeta))):
    REP[lab] = X.p2_replica(S, 3.2, 0.03, tau, 4.0, 150, 16, 0)
    r = REP[lab]
    print("    replica %-10s  E[(f_full-f_tilde)^2] for Y: %.2e +- %.2e (Var Y %.2e, mean within-state variance %.2e); for lit: %.2e +- %.2e" % (
        lab, r["Y"][0], r["Y"][1], r["Y"][3], r["Y"][2], r["lit"][0], r["lit"][1]), flush=True)
# the swapped starts: how many have a negative sending (review F6)
e0p, s0p, _ = X.p2_ensemble(S, 3.2, 166, 3000)
rngp = np.random.default_rng(4000); hidp = (e0p * S.a) @ S.N; nneg = 0; ntot = 0
for i in range(150):
    js = rngp.choice(np.delete(np.arange(166), i), size=16, replace=False)
    u_sw = (e0p[i] * S.a)[None, :] + (hidp[js] - hidp[i][None, :]) @ S.N.T
    nneg += int(np.sum((u_sw / S.a).min(1) < 0)); ntot += 16
print("    swapped starts (same Z, another member's hidden part) with some sending below zero: %d of %d" % (nneg, ntot), flush=True)
r = REP["equal"]
check("P2-REP-EQ", "equal rates: E[(f_full - f_tilde)^2], which is zero when the hidden part adds nothing (Monte Carlo conditional means, no fitting), is zero within error",
      abs(r["Y"][0]) < 3 * r["Y"][1] + 1e-12 and abs(r["Y"][0]) / r["Y"][3] < 1e-3, "%.2e +- %.2e, i.e. %.1e of Var Y" % (r["Y"][0], r["Y"][1], r["Y"][0] / r["Y"][3]), "3 s.e. and 1e-3 of Var Y")
ru, ru2 = REP["spread 0.7"], REP["spread 1.4"]
check("P2-REP-UNEQ", "unequal rates: E[(f_full - f_tilde)^2] is above zero and larger for the larger spread; it is an UPPER BOUND on the information the hidden part adds (f_tilde draws hidden parts from the marginal, not from their law given Z), not an estimate of it",
      ru["Y"][0] > 3 * ru["Y"][1] and ru2["Y"][0] > ru["Y"][0], "spread 0.7: %.2e +- %.2e (%.2f%% of Var Y); spread 1.4: %.2e +- %.2e (%.2f%% of Var Y)" % (
          ru["Y"][0], ru["Y"][1], 100 * ru["Y"][0] / ru["Y"][3], ru2["Y"][0], ru2["Y"][1], 100 * ru2["Y"][0] / ru2["Y"][3]), "> 3 s.e.; increasing")
TIK = {}
for lab, tau in (("equal", np.ones(P)), ("spread 0.7", np.exp(0.7 * zeta))):
    TIK[lab] = X.p2_series(S, 3.2, 0.03, tau, 4.0, 1500, 1000, range(3))
    t_ = TIK[lab]
    print("    Tikhonov %-10s R2(Z) %.4f+-%.4f  R2(full) %.4f+-%.4f  gain from full %.4f+-%.4f  Brier(Z) %.4f  Brier gain %.4f+-%.4f  lit fraction %.2f" % (
        lab, t_["R2Z"].mean(), t_["R2Z"].std(ddof=1), t_["R2F"].mean(), t_["R2F"].std(ddof=1), t_["dR2"].mean(), t_["dR2"].std(ddof=1),
        t_["BrierZ"].mean(), t_["dBrier"].mean(), t_["dBrier"].std(ddof=1), t_["lit"].mean()), flush=True)
t_ = TIK["equal"]
check("P2-TIK-EQ", "equal rates, one Tikhonov least-squares family on [x, x^2]: the full-state forecaster does not beat the Z forecaster (3 seeds)",
      t_["dR2"].mean() <= 2 * t_["dR2"].std(ddof=1) and t_["dBrier"].mean() <= 2 * t_["dBrier"].std(ddof=1),
      "R2 gain %.4f +- %.4f, Brier gain %.4f +- %.4f" % (t_["dR2"].mean(), t_["dR2"].std(ddof=1), t_["dBrier"].mean(), t_["dBrier"].std(ddof=1)), "<= 2 s.d.")
t_ = TIK["spread 0.7"]
neg("P2-TIK", "with unequal rates a fitted forecaster on the full state beats one on Z",
    "spread 0.7, the same family: R2 gain %.4f +- %.4f and Brier gain %.4f +- %.4f; the replica upper bound on the information (%.2f%% of Var Y) is below what the 600-feature fit can use" % (
        t_["dR2"].mean(), t_["dR2"].std(ddof=1), t_["dBrier"].mean(), t_["dBrier"].std(ddof=1), 100 * ru["Y"][0] / ru["Y"][3]),
    ok=t_["dR2"].mean() <= 0)

# =============================================================== P3: D(t)
print("=== P3: disagreement D(t) between three coarse descriptions", flush=True)
# (a) the definition of D, against an exact-rational reimplementation (review F7 / mutant M5)
rngd = np.random.default_rng(17)
kD, TD, leadD, WnD = 3, 40, 3, 7
pr_ = rngd.standard_normal((kD, TD)); y_ = rngd.standard_normal(TD)
Dfl, _ = X.disagreement(pr_, y_, leadD, WnD)
eps = Fr(1e-12)
PF = [[Fr(float(v)) for v in row] for row in pr_]; YF = [Fr(float(v)) for v in y_]
Dex = []
for t in range(TD):
    hi = t - leadD
    if hi >= 1:
        lo = max(0, hi - WnD)
        mse = [sum((PF[i][j] - YF[j + leadD]) ** 2 for j in range(lo, hi + 1)) / (hi + 1 - lo) for i in range(kD)]
        w = [1 / (m + eps) for m in mse]; sw = sum(w); w = [v / sw for v in w]
    else:
        w = [Fr(1, kD)] * kD
    ph = sum(w[i] * PF[i][t] for i in range(kD))
    Dex.append(sum(w[i] * (PF[i][t] - ph) ** 2 for i in range(kD)))
rel = max(abs(float(Fr(float(a)) - b)) / float(b) for a, b in zip(Dfl, Dex) if b > 0)
Dsame, _ = X.disagreement(np.repeat(pr_[:1], 3, 0), y_, leadD, WnD)
check("P3-D-DEF", "the disagreement D(t) = sum_i w_i (p_i - p_hat)^2 with weights proportional to 1/(windowed mean squared error of the forecasts whose outcomes are known) equals an exact-rational reimplementation; it is zero when the forecasts agree",
      rel < 1e-9 and np.max(Dsame) < 1e-25 and np.all(Dfl >= 0), "max relative difference %.1e over %d times; identical forecasts give max D %.1e" % (rel, TD, np.max(Dsame)),
      "1e-9 relative; identical forecasts below 1e-25 (zero up to rounding of weights that sum to one)")

S = SET[("shadow_len", 24)]
P3 = {}
CACHE = {}
for (tr, d) in (("down", 0.0), ("up", 0.01)):
    fl = FOLDS[("shadow_len", 24, d)][2]
    for rate in (5e-3, 5e-2):
        spec = X.make_spec(S, tr, fl, d, rate=rate)
        res = X.p3_setting(S, spec, rate, 0.03, 16, 8, 11, Lead=2.0, gain_inputs=(tr == "down" and rate == 5e-3))
        sm = X.summarize_rows(res["rows"], 2.0)
        P3[(tr, d, rate)] = (spec, sm)
        CACHE[("shadow_len", 24, tr, d, rate, 0.03)] = {"sm": sm, "fold": spec["g_fold"], "Lead": 2.0}
        print("    %-4s drive %.2f rate %.0e noise 0.03: fold %.4f, jump at gain %.4f (%.1f time units after the fold); D peak %+.2f, var peak %+.2f, ac1 peak %+.2f time units from the jump; D peak %+.4f in gain from the fold; Kendall tau before the jump D %.2f var %.2f ac1 %.2f; D/baseline at -4,-2,-1,0,+1 leads %s; var %s" % (
            tr, d, rate, spec["g_fold"], sm["gc"], sm["delay_tb_tc"], sm["D"]["lag_med"], sm["var"]["lag_med"], sm["ac1"]["lag_med"],
            sm["D"]["dgain_med"], sm["D"]["kendall_med"], sm["var"]["kendall_med"], sm["ac1"]["kendall_med"],
            [round(sm["D"]["profile"].get(o, np.nan), 2) for o in (-4, -2, -1, 0, 1)],
            [round(sm["var"]["profile"].get(o, np.nan), 1) for o in (-4, -2, -1, 0, 1)]), flush=True)
sd, sf = P3[("down", 0.0, 5e-3)][1], P3[("down", 0.0, 5e-2)][1]
check("P3-D-RATE", "lit to dark (length-even, n=24, noise 0.03): D's largest value moves, in gain from the fold, when only the sweep rate changes (5e-3 vs 5e-2): its place is not invariant",
      abs(sd["D"]["dgain_med"] - sf["D"]["dgain_med"]) > 0.1, "%+.3f at rate 5e-3, %+.3f at rate 5e-2; in time from the jump %+.2f and %+.2f" % (
          sd["D"]["dgain_med"], sf["D"]["dgain_med"], sd["D"]["lag_med"], sf["D"]["lag_med"]), "difference > 0.1 in gain")
su = P3[("up", 0.01, 5e-3)][1]
check("P3-VAR", "slow up-sweep with drive (rate 5e-3, noise 0.03): the variance of Y rises before the jump earlier than D does (ratio to baseline at 4 leads before the jump)",
      su["var"]["profile"][-4] > su["D"]["profile"][-4] and su["var"]["kendall_med"] > su["D"]["kendall_med"],
      "var %.2f vs D %.2f at -4 leads; Kendall tau var %.2f vs D %.2f" % (su["var"]["profile"][-4], su["D"]["profile"][-4], su["var"]["kendall_med"], su["D"]["kendall_med"]), "comparison")
# the hidden-loop description carries no information about Z's future (equal rates): pathwise
spec = P3[("down", 0.0, 5e-3)][0]
S = SET[("shadow_len", 24)]; P = S.P
M = 6
e0 = np.repeat(spec["start_e"][None, :], M, 0); s0 = np.repeat(spec["start_s"][None, :], M, 0)
g_fn = lambda t: spec["g_start"] - 5e-3 * t
tcross = (spec["g_start"] - spec["g_fold"]) / 5e-3
eA, sA, _ = L.em_path(S, e0, s0, g_fn, tcross, 0.02, np.ones(P), 0.0, 0.03, 123)
hA = (eA * S.a) @ S.N
eB = eA + ((np.roll(hA, 1, axis=0) - hA) @ S.N.T) / S.a           # hidden part of the next run
sep = {}
for lab, tau in (("equal", np.ones(P)), ("unequal", np.exp(0.7 * np.random.default_rng(5).standard_normal(P)))):
    _, _, Y1 = L.em_path(S, eA, sA, g_fn, 40.0, 0.02, tau, 0.0, 0.03, 321, t0=tcross)
    _, _, Y2 = L.em_path(S, eB, sA, g_fn, 40.0, 0.02, tau, 0.0, 0.03, 321, t0=tcross)
    sep[lab] = np.max(np.abs(Y1.sum(2) - Y2.sum(2))) / np.max(np.abs(Y1.sum(2)))
check("P3-B-DIRECT", "at the fold crossing of a noisy sweep, swapping the hidden-loop part between runs (Z kept) leaves the next 40 time units of Y unchanged under the same noise when rates are equal",
      sep["equal"] < 1e-12 and sep["unequal"] > 1e-4, "max relative change of Y: %.1e (equal), %.1e (unequal, spread 0.7)" % (sep["equal"], sep["unequal"]), "1e-12 vs > 1e-4")
sdn = P3[("down", 0.0, 5e-3)][1]
neg("P3-FIT", "a fitted forecaster gains from the hidden-loop description only if it carries information beyond Z",
    "equal rates (where it carries none, P3-B-DIRECT), the Z+hidden forecaster's squared error near the jump is %.3f of the Z forecaster's (log ratio %.3f +- %.3f over 8 test runs): the gain is the family's misfit of a function of Z, not information" % (
        sdn["near_ratio_ZB_Z"], sdn["near_logratio_mean"], sdn["near_logratio_se"]),
    ok=sdn["near_logratio_mean"] + 2 * sdn["near_logratio_se"] < 0)
zg, zbg = sdn["near_logratio_Zg_Z"], sdn["near_logratio_ZBg_Zg"]
check("P3-GAIN", "the misfit reading survives the reviewer's test: giving every forecaster the (otherwise unseen) gain changes the Z forecaster's error near the jump by little, while the hidden description still lowers the error beyond Z + gain",
      abs(zg[0]) < 0.05 and zbg[0] + 2 * zbg[1] < 0, "log error ratio Z+gain / Z %+.3f +- %.3f; Z+hidden+gain / Z+gain %+.3f +- %.3f" % (zg[0], zg[1], zbg[0], zbg[1]),
      "|Z+gain / Z| < 0.05; Z+hidden+gain / Z+gain below zero by 2 s.e.")

# (b) the sweeps at n = 24, per kind of transition (sections A-C of track5_sweeps.py, seed 11;
# the n = 48 settings and sections D-F run in track5_sweeps.py only, for runtime)
print("=== P3 sweeps at n=24 (seed 11): per kind of transition", flush=True)
t_sw = time.time()
# two settings (up-sweeps at rate 5e-4 with noise 0.3) have no window to analyse: noise lit the
# cone near the start; numpy's "All-NaN slice" warnings for them are silenced, the nan rows kept
warnings.filterwarnings("ignore", message="All-NaN slice encountered")
SW ={"A": [], "B": [], "C": []}
SWR = {"A": [], "B": [], "C": []}   # the sweep rate of each kept setting (added after the recheck)
for sec, kinds, tr, d in (("A", ("shadow_len", "shadow_angle"), "down", 0.0), ("B", ("shadow_len", "shadow_angle"), "up", 0.01),
                          ("C", ("two",), "down", 0.0)):
    for kind in kinds:
        S = SET[(kind, 24)]
        for rate in (5e-4, 5e-3, 5e-2):
            for noise in (0.003, 0.03, 0.3):
                key = (kind, 24, tr, d, rate, noise)
                if key not in CACHE:
                    spec = X.make_spec(S, tr, FOLDS[(kind, 24, d)][2], d, rate=rate)
                    res = X.p3_setting(S, spec, rate, noise, 16, 8, 11, Lead=2.0)
                    CACHE[key] = {"sm": X.summarize_rows(res["rows"], 2.0), "fold": spec["g_fold"], "Lead": 2.0}
                if CACHE[key]["sm"]["n_ok"] > 0:
                    SW[sec].append(CACHE[key]); SWR[sec].append(rate)
print("    (sweeps time %.1fs)" % (time.time() - t_sw), flush=True)
GS = {}
for sec, lab in (("A", "A: Shadow lit to dark, no drive"), ("B", "B: Shadow low to lit, drive 0.01"), ("C", "C: two points, spread lit state ends")):
    GS[sec] = X.group_stats(SW[sec]); X.print_group_stats(lab + ", n=24", GS[sec])
GS["pool"] = X.group_stats(SW["A"] + SW["B"] + SW["C"]); X.print_group_stats("pooled A-C, n=24", GS["pool"])
A_, B_, C_, Q_ = GS["A"], GS["B"], GS["C"], GS["pool"]
lagA = A_["D"]["lag"] / 2.0; lagA = lagA[np.isfinite(lagA)]
A_slow = X.group_stats([c for c, r in zip(SW["A"], SWR["A"]) if r < 5e-2])   # without the fast sweeps (start-up transients, P3-START)
check("P3-SW-A-WHERE", "lit to dark under Shadow (18 settings at n=24): in gain, D's largest value (median over test runs) sits close to the fold (median distance below 0.1); it comes before the jump in some settings and after it in others; over all settings it is more often before, but that majority is the fast sweeps, whose largest value is a start-up transient: without them it is not more often before than after",
      A_["D"]["absdgain_med"] < 0.1 and A_["D"]["before"] >= 1 and A_["D"]["after"] >= 1
      and A_["D"]["before"] > A_["D"]["after"] and A_slow["D"]["before"] <= A_slow["D"]["after"],
      "all settings: before %d, at %d, after %d of %d; without the rate-5e-2 sweeps: before %d, after %d of %d; distance in gain from the fold: median %.3f, signed median %+.3f" % (
          A_["D"]["before"], A_["D"]["at"], A_["D"]["after"], A_["D"]["n_fin"], A_slow["D"]["before"], A_slow["D"]["after"], A_slow["D"]["n_fin"], A_["D"]["absdgain_med"], A_["D"]["dgain_med"]),
      "median |gain offset| < 0.1; both signs occur; before > after with the fast sweeps, before <= after without them")
check("P3-SW-A-NOTINV", "lit to dark under Shadow: the timing of D's largest value is not the same across settings: it comes before the jump in some and after it in others, over a span of more than 10 leads",
      A_["D"]["before"] >= 1 and A_["D"]["after"] >= 1 and (lagA.max() - lagA.min()) > 10,
      "median time of D's largest value from the jump ranges over [%+.1f, %+.1f] leads" % (lagA.min(), lagA.max()), "both signs; span > 10 leads")
check("P3-SW-A-WARN", "lit to dark under Shadow: as a warning that rises before the jump, D is weaker than the variance of the total sending (fewer settings above twice baseline 4 leads before the jump; fewer rising trends)",
      A_["D"]["rise-4"][0] < A_["var"]["rise-4"][0] and A_["D"]["kendall"][0] < A_["var"]["kendall"][0],
      "above 2x baseline at -4 leads: D %d/%d, variance %d/%d; Kendall > 0.3: D %d/%d, variance %d/%d" % (
          A_["D"]["rise-4"] + A_["var"]["rise-4"] + A_["D"]["kendall"] + A_["var"]["kendall"]), "D count < variance count, both")
check("P3-SW-B", "low to lit with drive under Shadow (n=24): D's largest value comes after the jump in most settings, and D warns less often than the variance",
      B_["D"]["after"] > B_["D"]["n_fin"] / 2 and B_["D"]["rise-4"][0] < B_["var"]["rise-4"][0] and B_["D"]["kendall"][0] < B_["var"]["kendall"][0],
      "after %d of %d; above 2x baseline at -4 leads: D %d/%d, variance %d/%d; Kendall > 0.3: D %d/%d, variance %d/%d" % (
          (B_["D"]["after"], B_["D"]["n_fin"]) + B_["D"]["rise-4"] + B_["var"]["rise-4"] + B_["D"]["kendall"] + B_["var"]["kendall"]),
      "after > half; D counts < variance counts")
check("P3-SW-C", "two points, the spread lit state ends (n=24): D's largest value comes before the jump in most settings, and D warns no more often than the variance",
      C_["D"]["before"] > C_["D"]["n_fin"] / 2 and C_["D"]["rise-4"][0] <= C_["var"]["rise-4"][0] and C_["D"]["kendall"][0] <= C_["var"]["kendall"][0],
      "before %d of %d; above 2x baseline at -4 leads: D %d/%d, variance %d/%d; Kendall > 0.3: D %d/%d, variance %d/%d" % (
          (C_["D"]["before"], C_["D"]["n_fin"]) + C_["D"]["rise-4"] + C_["var"]["rise-4"] + C_["D"]["kendall"] + C_["var"]["kendall"]),
      "before > half; D counts <= variance counts")
check("P3-SW-POOL", "pooled over the 43 settings at n=24 with an indicator (seed 11): the counts the reviewer read for this subset (D above twice baseline at -4 leads 22%, variance 61%; rising trend D 16%, variance 56%) are reproduced exactly",
      Q_["D"]["rise-4"] == (9, 41) and Q_["var"]["rise-4"] == (25, 41) and Q_["D"]["kendall"] == (7, 43) and Q_["var"]["kendall"] == (24, 43),
      "D %d/%d, variance %d/%d at -4 leads; Kendall D %d/%d, variance %d/%d" % (
          Q_["D"]["rise-4"] + Q_["var"]["rise-4"] + Q_["D"]["kendall"] + Q_["var"]["kendall"]), "exact counts")
# the fast sweep: does D's largest value follow the fold or the start of the sweep? (review F2)
S = SET[("shadow_len", 24)]
offs = {0.25: P3[("down", 0.0, 5e-2)][1]}
for mg in (0.75, 1.5):
    spec = X.make_spec(S, "down", FOLDS[("shadow_len", 24, 0.0)][2], 0.0, rate=5e-2, margin=mg)
    res = X.p3_setting(S, spec, 5e-2, 0.03, 16, 8, 11, Lead=2.0)
    offs[mg] = X.summarize_rows(res["rows"], 2.0)
after_start = {mg: (mg - offs[mg]["D"]["dgain_med"]) / 5e-2 for mg in offs}
jumps = [offs[mg]["gc"] for mg in offs]
check("P3-START", "fast lit-to-dark sweep (rate 5e-2, length-even, n=24, noise 0.03) started 0.25, 0.75, 1.5 above the fold: the jump stays put but D's largest value moves with the start, a few time units after it (a start-up transient, not a property of the fold)",
      max(jumps) - min(jumps) < 0.02 and max(o["D"]["dgain_med"] for o in offs.values()) - min(o["D"]["dgain_med"] for o in offs.values()) > 0.5
      and max(after_start.values()) < 15,
      "jump at gains %s; D's largest value %s in gain from the fold, %s time units after the start" % (
          ", ".join("%.4f" % g for g in jumps), ", ".join("%+.3f" % offs[mg]["D"]["dgain_med"] for mg in offs),
          ", ".join("%.1f" % after_start[mg] for mg in offs)), "jump spread < 0.02; D offset spread > 0.5; within 15 time units of the start")

rt = time.time() - T0
print("runtime %.1f s" % rt)
print("SUMMARY T5: %d/%d checks passed" % (NPASS, NTOT))
sys.exit(0 if NPASS == NTOT else 1)
