"""p07: hardening time as a function of height and of departure of the lighting places.

Geometry (S3): a place at (r,h), departure d = r + h - 1 >= 0, lights the strip of its own
meridian between heights 1 - r = h - d and h. Only d <= h is treated (otherwise the down arm
passes below the base: a case the owner left open; not legislated here).
Lattice: N cells per unit height; departure n = d*N cells.
Medium, two candidates (S6):
  removal  : all of the emission travels on the two arms, half each, amount kept exp(-gamma d)
  smearing : two-cast walk, switch direction with probability a between steps, nothing lost
Surface area per unit height per unit angle at height h: sqrt(2)*(1-h)  (slant factor sqrt 2).
Local law: plain saturation M0, half-hardening time t_half = ln 2 / (kappa * I).
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> p07_height_departure.py
"""
import numpy as np

N = 100          # cells per unit height
KAPPA = 1.0
P = 1.0          # emitted power per unit angle of the ring of places


def walk_landing(n, a):
    """Distribution over k = number of down steps (0..n) after n steps; start 50/50."""
    if n == 0:
        return np.array([1.0])
    # f[dir][k], dir 0 = down, 1 = across ; after first step
    down = np.zeros(n + 1); acr = np.zeros(n + 1)
    down[1] = 0.5; acr[0] = 0.5
    for _ in range(n - 1):
        nd = np.zeros(n + 1); na = np.zeros(n + 1)
        # switch (or not) then step
        sd = (1 - a) * down + a * acr      # mass heading down for next step
        sa = (1 - a) * acr + a * down
        nd[1:] = sd[:-1]
        na[:] = sa
        down, acr = nd, na
    return down + acr


# check S6(b) numbers quoted in the brief
print("=== two-cast walk, a = 0.1: share on the two cast points and in the middle half ===")
for n in [4, 16, 64]:
    m = walk_landing(n, 0.1)
    k = np.arange(n + 1)
    mid = m[(k >= n / 4) & (k <= 3 * n / 4)].sum()
    print(f"d={n} cells: cast points {m[0]+m[-1]:.4f}, middle half {mid:.4f}, total {m.sum():.6f}, "
          f"(1-a)^(d-1)={(0.9)**(n-1):.4f}")

print("\n=== flux and half-hardening time at landing patches ===")
print("I(h') = P * share(h') * transmission / (sqrt2 (1-h') /N); t_half = ln2/(kappa I)")
gamma = 2.0
a = 0.1
rows = []
for hp in [0.3, 0.6, 0.9]:
    for d in [0.05, 0.1, 0.2, 0.3]:
        if d > hp + 1e-12:
            continue
        n = int(round(d * N))
        m = walk_landing(n, a)
        k = np.arange(n + 1)
        hl = hp - k / N                       # landing heights
        area = np.sqrt(2) * (1 - hl) / N      # per unit angle
        # removal: half at each cast point
        I_rem_dn = P * 0.5 * np.exp(-gamma * d) / area[-1]
        I_rem_ac = P * 0.5 * np.exp(-gamma * d) / area[0]
        I_sm = P * m / area
        kc = n // 2
        t = lambda I: np.log(2) / (KAPPA * I)
        rows.append((hp, d, t(I_rem_ac), t(I_rem_dn), t(I_sm[0]), t(I_sm[-1]), t(I_sm[kc])))
print(f"{'h_p':>5} {'d':>5} | removal(g=2): across-pt  down-pt | smearing(a=.1): across-pt  down-pt  centre")
for r in rows:
    print(f"{r[0]:5.2f} {r[1]:5.2f} | {r[2]:12.5f} {r[3]:9.5f} | {r[4]:12.5f} {r[5]:9.5f} {r[6]:9.5f}")

print("\n=== scaling with departure at fixed landing height (removal vs smearing) ===")
print("removal: t_half proportional to exp(gamma d)/(1-h')^-1 ; smearing: cast points ~ (1-a)^-(n-1), centre ~ sqrt(n)")
for n in [4, 8, 16, 32, 64]:
    m = walk_landing(n, a)
    print(f"n={n:3d}: removal factor exp(gamma n/N)={np.exp(gamma*n/N):.4f}; "
          f"smearing 1/share at cast pt={1/m[0]:9.3f}, 1/share at centre={1/m[n//2]:8.3f}, "
          f"sqrt(n)*1/share_centre^-1 ratio={(1/m[n//2])/np.sqrt(n):.3f}")

print("\n=== band totals: work to harden a band, and time at equal power per unit height ===")
print("structure per unit area from rho0 to 1 costs (1-rho0)/kappa; band area per unit height 2 pi sqrt2 (1-h)")
for h in [0.0, 0.25, 0.5, 0.75, 0.9, 0.99]:
    area = 2 * np.pi * np.sqrt(2) * (1 - h)
    work = (1 - 0.0) / KAPPA * area
    Ph = 1.0
    t = np.log(2) * area / (KAPPA * Ph)
    print(f"h={h:4.2f}: area/height={area:7.4f}, work to harden from rho=0: {work:7.4f}, "
          f"t_half at power 1 per unit height spread evenly: {t:7.4f}")

print("\n=== pseudo-front under angular-uniform lighting (no lateral coupling) ===")
print("if each landing height gets the same power per unit angle per unit height, I(h) = c0/(sqrt2 (1-h));")
print("then t_half(h) = ln2 sqrt2 (1-h)/(kappa c0): the half-hardened line moves from A toward the base")
c0 = 1.0
for t in [0.1, 0.3, 0.5, 0.9]:
    oneminush = KAPPA * c0 * t / (np.log(2) * np.sqrt(2))
    print(f"t={t}: half-hardened down to 1-h = {oneminush:.4f}  (h = {1-oneminush:.4f}); speed in height {KAPPA*c0/(np.log(2)*np.sqrt(2)):.4f}")
