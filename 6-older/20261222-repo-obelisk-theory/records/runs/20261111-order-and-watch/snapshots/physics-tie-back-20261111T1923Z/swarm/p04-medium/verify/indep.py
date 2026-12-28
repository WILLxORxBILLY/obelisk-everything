"""Independent checker's script for p04-medium (verifier-written, does not import the package's code).

Methods deliberately different from walk.py:
  A. brute-force enumeration of all 2^d heading sequences (small d), with exact rationals;
  B. polynomial generating-function product (2x2 matrices of polynomials in z, z marks a down step);
  C. vectorised Monte Carlo of individual quanta (for d = 64) and of the continuous-time telegraph
     process (exponential switching times) for the continuum limit;
  D. explicit two-heading update on the 2-D (r, h) lattice of positions, to check Lemma 1 and the
     conserved / decaying quantities;
  E. T6: weighted least-squares on log totals and log shares (not maximum likelihood);
  F. scipy.integrate.quad for the continuum density.
Run: cd <p04-medium>/verify; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python indep.py
"""
import itertools
from fractions import Fraction as Fr
from math import comb, exp, log, sqrt, pi
import numpy as np
from scipy.integrate import quad
from scipy.special import iv

rng = np.random.default_rng(7)
out = []
def P(*s):
    line = " ".join(str(x) for x in s); print(line); out.append(line)

# ---------------- A. brute force, exact rationals --------------------------------------------
def brute(d, a, pD):
    """Probability of K = #down steps; first heading by split, then d-1 switch occasions."""
    b = 1 - a
    dist = [Fr(0)] * (d + 1)
    for seq in itertools.product((0, 1), repeat=d):  # 1 = down
        w = pD if seq[0] == 1 else 1 - pD
        for i in range(1, d):
            w *= a if seq[i] != seq[i - 1] else b
        dist[sum(seq)] += w
    return dist

def closed(d, a, pD):  # Prop 1 as printed in RESULT.md, re-typed here
    b = 1 - a; pX = 1 - pD
    C = lambda n, m: comb(n, m) if (n >= 0 and 0 <= m <= n) else 0
    res = []
    for k in range(d + 1):
        n = d - k
        if k == d: res.append(pD * b ** (d - 1) + (pX * b ** (d - 1) if k == 0 else 0)); continue
        if k == 0: res.append(pX * b ** (d - 1)); continue
        s = 0
        for j in range(1, d + 1):
            if 2 * j - 1 <= d - 1:
                s += a ** (2 * j - 1) * b ** (d - 2 * j) * C(k - 1, j - 1) * C(n - 1, j - 1)
            if 2 * j <= d - 1:
                s += a ** (2 * j) * b ** (d - 1 - 2 * j) * (pD * C(k - 1, j) * C(n - 1, j - 1)
                                                           + pX * C(n - 1, j) * C(k - 1, j - 1))
        res.append(s)
    return res

def compact(d, a):
    b = 1 - a; res = [b ** (d - 1) / 2] + [0] * (d - 1) + [b ** (d - 1) / 2]
    for k in range(1, d):
        n = d - k; s = 0
        for j in range(1, min(k, n) + 1):
            c = comb(k - 1, j - 1) * comb(n - 1, j - 1)
            s += c * (a ** (2 * j - 1) * b ** (d - 2 * j)
                      + (a ** (2 * j) * b ** (d - 2 * j - 1) * Fr(d - 2 * j, 2 * j) if d > 2 * j else 0))
        res[k] = s
    return res

bad = 0
for d in range(2, 11):
    for a in (Fr(1, 10), Fr(1, 3), Fr(1, 2), Fr(7, 8)):
        for pD in (Fr(1, 2), Fr(1, 5), Fr(1)):
            B = brute(d, a, pD); Cf = closed(d, a, pD)
            if B != Cf: bad += 1
            if B[0] + B[d] != (1 - a) ** (d - 1): bad += 1
            mean = sum(k * B[k] for k in range(d + 1))
            rho = 1 - 2 * a
            if mean != Fr(d, 2) + (pD - Fr(1, 2)) * (1 - rho ** d) / (1 - rho): bad += 1
            if pD == Fr(1, 2):
                if compact(d, a) != B: bad += 1
                var = sum(k * k * B[k] for k in range(d + 1)) - mean ** 2
                if var != Fr(1, 4) * (d * (1 + rho) / (1 - rho) - 2 * rho * (1 - rho ** d) / (1 - rho) ** 2): bad += 1
P("A. exact-rational brute force (d=2..10, 4 values of a, 3 splits): mismatches in Prop1 / Cor1 / mean / compact / var =", bad)

# ---------------- B. generating-function product ---------------------------------------------
def genfun(d, a, pD):
    """State vector of polynomials [down-heading, across-heading]; z^k = k down steps."""
    b = 1 - a
    vD = np.array([0.0, pD]); vX = np.array([1 - pD])   # after step 1
    for _ in range(d - 1):
        hD = b * np.pad(vD, (0, max(0, len(vX) - len(vD)))) + a * np.pad(vX, (0, max(0, len(vD) - len(vX))))
        hX = b * np.pad(vX, (0, max(0, len(vD) - len(vX)))) + a * np.pad(vD, (0, max(0, len(vX) - len(vD))))
        vD = np.convolve(hD, [0.0, 1.0]); vX = hX
    L = d + 1
    return np.pad(vD, (0, L - len(vD)))[:L] + np.pad(vX, (0, L - len(vX)))[:L]

P("B. session table from generating functions, a = 0.1, even split")
P(f"{'d':>3} {'cast pts':>8} {'incl mid':>9} {'strict mid':>10}")
for d in (4, 16, 64):
    g = genfun(d, 0.1, 0.5); k = np.arange(d + 1)
    P(f"{d:>3} {g[0]+g[d]:>8.4f} {g[(k>=d/4)&(k<=3*d/4)].sum():>9.4f} {g[(k>d/4)&(k<3*d/4)].sum():>10.4f}"
      f"   (1-a)^(d-1)={0.9**(d-1):.5f}, (1-a)^d={0.9**d:.5f}, total={g.sum():.12f}")

# ---------------- C1. Monte Carlo of quanta ---------------------------------------------------
P("C1. Monte Carlo, 2,000,000 quanta per d, a = 0.1, even split")
N = 2_000_000
for d in (4, 16, 64):
    head = rng.random(N) < 0.5
    K = head.astype(np.int64)
    for _ in range(d - 1):
        sw = rng.random(N) < 0.1
        head = head ^ sw
        K += head
    cast = np.mean((K == 0) | (K == d)); mid = np.mean((K >= d / 4) & (K <= 3 * d / 4))
    P(f"   d={d:3d}: cast {cast:.4f}  incl middle half {mid:.4f}  mean K {K.mean():.3f}  var K {K.var():.3f}")

# ---------------- C2/F. continuum ---------------------------------------------------------------
def g(xi, lam):
    z = 2 * lam * sqrt(xi * (1 - xi))
    return lam * exp(-lam) * (iv(0, z) + (lam * iv(1, z) / z if z > 0 else lam / 2))
P("F/C2. continuum density by quad vs continuous-time telegraph Monte Carlo (400,000 paths)")
for lam in (0.4, 1.6, 6.4):
    I = quad(g, 0, 1, args=(lam,), limit=200)[0]
    mid = quad(g, 0.25, 0.75, args=(lam,), limit=200)[0]
    # continuous-time: fraction of [0,1] spent heading down, switching rate lam, start 50/50
    M = 400_000
    down = rng.random(M) < 0.5; t = np.zeros(M); occ = np.zeros(M); alive = np.ones(M, bool)
    while alive.any():
        dt = rng.exponential(1 / lam, M)
        step = np.minimum(dt, 1 - t)
        occ += np.where(alive & down, step, 0); t = t + np.where(alive, step, 0)
        alive = t < 1 - 1e-15; down = down ^ alive
    atoms = np.mean((occ < 1e-12) | (occ > 1 - 1e-12))
    midmc = np.mean((occ >= 0.25) & (occ <= 0.75))
    P(f"   lam={lam}: integral {I:.6f} (1-e^-lam {1-exp(-lam):.6f}); atoms MC {atoms:.4f} vs e^-lam {exp(-lam):.4f};"
      f" middle half quad {mid:.4f} vs MC {midmc:.4f}")
# local-CLT check through the continuum: g(1/2) ~ sqrt(2 lam / pi) for large lam
for lam in (6.4, 25.6, 102.4):
    P(f"   g(1/2)/sqrt(2lam/pi) at lam={lam}: {g(0.5, lam)/sqrt(2*lam/pi):.4f}")

# ---------------- D. explicit 2-D lattice ----------------------------------------------------
P("D. explicit (r,h) lattice: place at gap d, track amounts by position, a = 0.1, pD = 0.8, gamma in {0, 0.05}")
def lattice(d, a, pD, gamma):
    # positions as integer (i, j): i = across steps taken, j = down steps taken; gap = d - i - j
    q = exp(-gamma)
    cur = {('D', 0, 1): pD * q, ('X', 1, 0): (1 - pD) * q}
    hist = []
    for t in range(1, d + 1):
        mass = sum(cur.values()); delta = sum(v if s == 'D' else -v for (s, i, j), v in cur.items())
        # pair amounts per position for Q
        pos = {}
        for (s, i, j), v in cur.items(): pos.setdefault((i, j), [0, 0])[0 if s == 'D' else 1] += v
        Q = sum(x * x + y * y for x, y in pos.values())
        gaps = {d - i - j for (s, i, j) in cur}
        hist.append((t, mass, delta, Q, gaps))
        if t == d: break
        nxt = {}
        for (i, j), (x, y) in pos.items():
            hd = (1 - a) * x + a * y; hx = (1 - a) * y + a * x
            nxt[('D', i, j + 1)] = nxt.get(('D', i, j + 1), 0) + hd * q
            nxt[('X', i + 1, j)] = nxt.get(('X', i + 1, j), 0) + hx * q
        cur = nxt
    land = np.zeros(d + 1)
    for (s, i, j), v in cur.items(): land[j] += v
    return hist, land
for gam in (0.0, 0.05):
    hist, land = lattice(20, 0.1, 0.8, gam)
    em = max(abs(m - exp(-gam * t)) for t, m, _, _, _ in hist)
    ed = max(abs(dl - exp(-gam * t) * 0.6 * 0.8 ** (t - 1)) for t, _, dl, _, _ in hist)
    gapok = all(gs == {20 - t} for t, _, _, _, gs in hist)
    Qs = [Q * exp(2 * gam * t) for t, _, _, Q, _ in hist]
    mono = all(Qs[i + 1] <= Qs[i] + 1e-15 for i in range(len(Qs) - 1))
    fac = np.abs(land - exp(-gam * 20) * genfun(20, 0.1, 0.8)).max()
    P(f"   gamma={gam}: mass err {em:.1e}; imbalance err {ed:.1e}; all amount at gap d-t at step t: {gapok};"
      f" Q (rescaled) nonincreasing: {mono}; landing = e^(-gamma d) x walk law err {fac:.1e}")
# Prop 5(iii) wording check: with pD = 1/2, Delta = 0 and both totals are conserved for every a
hist, _ = lattice(10, 0.3, 0.5, 0.0)
P(f"   pD=1/2, a=0.3: max |Delta| = {max(abs(h[2]) for h in hist):.1e} (both heading totals conserved)")

# ---------------- R9 numbers -------------------------------------------------------------------
P("R9: emission per unit target, a = 0.1, gamma = 0.05")
for d in (4, 16, 64, 256):
    gd = genfun(d, 0.1, 0.5)
    var = 0.25 * (d * 1.8 / 0.2 - 2 * 0.8 * (1 - 0.8 ** d) / 0.04)
    P(f"   d={d}: sharp rem {exp(0.05*d):.3f} smear {0.9**-(d-1):.3f} both {exp(0.05*d)*0.9**-(d-1):.3f};"
      f" mid cell smear {1/gd[d//2]:.3f} sqrt(2 pi var) {sqrt(2*pi*var):.3f} sqrt(pi d (1-a)/(2a)) {sqrt(pi*d*0.9/0.2):.3f}")

# ---------------- E. T6 by log-linear regression ---------------------------------------------
P("E. T6 by weighted log-linear regression (not ML). d = 2..40 step 2, E = 400 quanta, Poisson, 200 worlds per truth")
DS = np.arange(2, 41, 2); E = 400.0
laws = {d: genfun(int(d), 0.0, 0.5) for d in DS}
def mean_counts(gm, a):
    return [E * exp(-gm * d) * genfun(int(d), a, 0.5) for d in DS]
def wls(x, y, w):
    W = np.sum(w); xm = np.sum(w * x) / W; ym = np.sum(w * y) / W
    sxx = np.sum(w * (x - xm) ** 2); slope = np.sum(w * (x - xm) * (y - ym)) / sxx
    return slope, 1 / sqrt(sxx)
for name, (gm, a) in {"removal": (0.05, 0.0), "smearing": (0.0, 0.1), "both": (0.05, 0.1)}.items():
    calls = {"removal": 0, "smearing": 0, "both": 0, "neither": 0}; gh = []; ah = []
    mc = mean_counts(gm, a)
    for _ in range(200):
        data = [rng.poisson(m) for m in mc]
        tot = np.array([x.sum() for x in data], float); cast = np.array([x[0] + x[-1] for x in data], float)
        # slope of ln(total) = -gamma ; var(ln tot) ~ 1/tot
        s1, se1 = wls(DS, np.log(np.maximum(tot, 0.5)), tot)
        # slope of ln(cast/tot) = ln(1-a); binomial var ~ (1-p)/(n p)
        p = np.clip(cast / tot, 1e-6, 1 - 1e-9); keep = cast > 0
        w2 = (tot * p / (1 - p + 1e-12))[keep]
        if keep.sum() >= 2:
            # the exact law has slope ln(1-a) and intercept -ln(1-a): fit slope only
            s2, se2 = wls(DS[keep], np.log(p[keep]), np.minimum(w2, 1e9))
        else:
            s2, se2 = -1.0, 1.0
        rem = (-s1) / se1 > 2.576; sm = (-s2) / se2 > 2.576
        calls[{(True, True): "both", (True, False): "removal", (False, True): "smearing", (False, False): "neither"}[(rem, sm)]] += 1
        gh.append(-s1); ah.append(1 - exp(s2))
    P(f"   truth {name:8s}: gamma_hat {np.mean(gh):.4f}+-{np.std(gh):.4f}, a_hat {np.mean(ah):.4f}+-{np.std(ah):.4f}, calls {calls}")
# confound
P("   confound: smearing a=0.1 vs removal gamma*=-ln(0.9), cast-point arrival ratio at d=2,8,32:",
  [round(float((genfun(d, 0.1, .5)[0] + genfun(d, 0.1, .5)[d]) / (0.9 ** d)), 6) for d in (2, 8, 32)])

with open("indep_output.txt", "w") as f:
    f.write("\n".join(out) + "\n")
