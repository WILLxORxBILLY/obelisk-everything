"""S6(b) smearing, the two-cast walk, computed exactly (no sampling).

Model (from BRIEF section 4, S6(b)): a place at lattice departure n (cells) holds half its
emission heading 'down' and half heading 'across'. The first step goes in the held direction;
before each later step the direction switches with chance a. After exactly n steps every walker
is on the surface. k = number of down-steps; landing height = h - k*cell (k=0: across cast
point at height h; k=n: down cast point at height 1-r).

Outputs:
 1. check against the brief's numbers (a=0.1: d=4,16,64 -> mass at the two cast points, mass in
    the middle half of the strip);
 2. fraction of the emission that lands within depth eps of A, for a place at height h, as a
    function of departure d (continuum cell size 1/N);
 3. symmetry check: the same fraction for the wide end (heights <= eps) from the mirror place.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> walk.py
"""
import numpy as np


def landing_distribution(n, a):
    """P(k down-steps) after n steps, mixture of start-down and start-across (1/2 each)."""
    # state: (k, current direction) ; dir 0 = across, 1 = down
    P = np.zeros((n + 1, 2))
    P[0, 0] = 0.5          # start across, first step across
    P[1, 1] = 0.5          # start down, first step down
    for _ in range(n - 1):
        Q = np.zeros_like(P)
        # stay or switch, then step
        stay_across = P[:, 0] * (1 - a); sw_to_down = P[:, 0] * a
        stay_down = P[:, 1] * (1 - a);   sw_to_across = P[:, 1] * a
        Q[:, 0] += stay_across + sw_to_across            # across step: k unchanged
        Q[1:, 1] += (stay_down + sw_to_down)[:-1]        # down step: k+1
        P = Q
    return P.sum(axis=1)


def brief_check():
    print("== check of brief S6(b) numbers, a = 0.1 ==")
    for n in (4, 16, 64):
        p = landing_distribution(n, 0.1)
        ends = p[0] + p[n]
        k = np.arange(n + 1)
        mid = p[(k >= n / 4) & (k <= 3 * n / 4)].sum()
        print(f"d={n:3d}: at the two cast points {ends:.4f}; middle half {mid:.4f}; "
              f"(1-a)^(d-1) = {0.9**(n-1):.4f}")


def cap_fraction(h, d, eps, N, a):
    """Fraction of a place's emission landing at heights >= 1-eps.
    Place at height h, departure d (both in units of the cone), N cells per unit."""
    n = int(round(d * N))
    if n == 0:
        return float(h >= 1 - eps)
    p = landing_distribution(n, a)
    k = np.arange(n + 1)
    land = h - k / N
    return p[land >= 1 - eps - 1e-12].sum()


def wide_fraction(r, d, eps, N, a):
    """Mirror: fraction landing at heights <= eps for the place with the roles of r,h swapped."""
    n = int(round(d * N))
    p = landing_distribution(n, a)
    k = np.arange(n + 1)
    h = 1 + d - r
    land = h - k / N
    return p[land <= eps + 1e-12].sum()


if __name__ == "__main__":
    brief_check()
    N = 200
    lam = 10.0          # switching rate per unit length; a = lam / N
    a = lam / N
    eps = 0.1
    print(f"\n== fraction landing within depth eps={eps} of A; N={N}, a={a} (rate {lam}/unit) ==")
    print("place height h = 1 (level with A) and h = 0.95; departures d")
    print(f"{'d':>6} {'h=1.00':>10} {'h=0.95':>10} {'atom e^-lam d /2':>18} {'wide end (mirror of h=1)':>26}")
    for d in (0.02, 0.05, 0.1, 0.2, 0.3, 0.5, 0.8, 1.0):
        f1 = cap_fraction(1.0, d, eps, N, a)
        f2 = cap_fraction(0.95, d, eps, N, a)
        atom = 0.5 * (1 - a) ** (int(round(d * N)) - 1)
        # mirror of place (r = d, h = 1): (r = 1, h = d)
        fw = wide_fraction(1.0, d, eps, N, a)
        print(f"{d:6.2f} {f1:10.5f} {f2:10.5f} {atom:18.5f} {fw:26.5f}")
    print("\n== dependence on the cap depth eps at fixed departure d = 0.5, place at h = 1 ==")
    for e in (0.2, 0.1, 0.05, 0.02, 0.01, 0.005):
        print(f"eps={e:6.3f}: fraction {cap_fraction(1.0, 0.5, e, N, a):.5f}")
    print("(the floor as eps->0 is the across-arm atom, (1/2)(1-a)^(n-1) =",
          f"{0.5*(1-a)**(int(0.5*N)-1):.5f})")
